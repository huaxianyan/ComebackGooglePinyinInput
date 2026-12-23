package com.google.android.inputmethod.pinyin.modernsettings.compose

import android.app.Activity
import android.content.Context
import android.content.Intent
import android.graphics.Bitmap
import android.net.Uri
import androidx.compose.foundation.layout.Box
import androidx.compose.material3.CircularProgressIndicator
import androidx.lifecycle.lifecycleScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.unit.dp
import java.io.File

/**
 * The Compose host for the custom-theme wizard.
 *
 * A second activity rather than a route of [ModernSettingsActivity]: the wizard
 * is a full-screen gesture surface, and it opens over a picture picker that
 * takes over the screen anyway. Putting it inside the settings hierarchy would
 * mean a route whose back behaviour is nothing like its neighbours'.
 *
 * It serves both halves of the legacy pair - the builder that creates a theme
 * from a picture and the editor that replaces the picture of an existing one -
 * because they are the same wizard. The only difference is where the picture
 * comes from and what is reported back:
 *
 * * no target extra: ask for a picture, and report the package written;
 * * a target extra: re-edit that package, and report the package written *and*
 *   the one removed, which is the pair the legacy editor reported and the pair
 *   the slot bridge reads.
 *
 * The result extra names are the legacy ones on purpose. They are the contract
 * between this activity and `SystemAutoThemeCompat`, which turns the pair into
 * the slot writes, so they are not this module's to rename.
 */
class ModernThemeBuilderActivity : ComponentActivity() {
    private var model by mutableStateOf<Any?>(null)
    private var bitmap by mutableStateOf<Bitmap?>(null)
    private var failure by mutableStateOf(false)
    private var editTarget: File? = null
    private var title: String? = null
    private var initialTransparency = ThemeBuilderBridge.DEFAULT_TRANSPARENCY
    private var initialCropScale = 0f
    private var initialCropCenter = 0f to 0f
    private var initialStep = ThemeBuilderStep.Crop

    /**
     * Where the picture came from, kept so a rebuild can fetch it again.
     *
     * The decoded bitmap is far too large for a saved-state bundle, and the
     * picked URI is what the picture is: re-reading it gives the same pixels.
     * Re-editing an existing theme does not need this - the package is still on
     * disk and [editTarget] names it.
     */
    private var sourceUri: Uri? = null

    /** The framing the user has set up, so a rebuild can put it back. */
    private var framing: ThemeBuilderFraming? = null

    private val picker = registerForActivityResult(ActivityResultContracts.GetContent()) { uri ->
        if (uri == null) {
            // A cancelled picker is a cancelled wizard: there is nothing to go
            // back to, so leave rather than sit on an empty screen.
            leave()
            return@registerForActivityResult
        }
        sourceUri = uri
        loadImage(uri)
    }

    private fun loadImage(uri: Uri) {
        setContent {
            Box(Modifier.fillMaxSize(), contentAlignment = Alignment.Center) {
                CircularProgressIndicator()
            }
        }
        lifecycleScope.launch {
            val bytes = withContext(Dispatchers.IO) { readBytes(uri) }
            if (isFinishing || isDestroyed) return@launch
            if (bytes == null) fail() else start(bytes)
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        enableEdgeToEdge()
        super.onCreate(savedInstanceState)
        editTarget = intent?.getStringExtra(EXTRA_TARGET)
            ?.takeIf { it.isNotEmpty() }
            ?.let(::File)
        if (!ThemeBuilderBridge.available) {
            fail()
            return
        }
        // A rebuild is not "start over": the picture is re-read from where it
        // came from and the framing the user had set up is put back. Restarting
        // the picker here would throw away the picture they had already chosen.
        if (savedInstanceState != null && restore(savedInstanceState)) return
        val target = editTarget
        if (target == null) {
            picker.launch(IMAGE_TYPE)
        } else {
            val bytes = reopen(target)
            if (bytes == null) fail() else start(bytes)
        }
    }

    /**
     * Puts back the framing after the process was killed, and reports whether
     * there was anything to restore.
     *
     * Returning false lets onCreate fall through to the normal start, which is
     * what a rebuild before a picture was chosen has to do.
     */
    private fun restore(state: Bundle): Boolean {
        val uri = state.getString(KEY_SOURCE_URI)?.let(Uri::parse)
        val scale = state.getFloat(KEY_CROP_SCALE, 0f)
        if (uri == null && scale <= 0f) return false
        sourceUri = uri
        initialCropScale = scale
        initialCropCenter = state.getFloat(KEY_CROP_CENTER_X, 0f) to
            state.getFloat(KEY_CROP_CENTER_Y, 0f)
        initialTransparency = state.getFloat(KEY_TRANSPARENCY, initialTransparency)
        initialStep = when (state.getInt(KEY_STEP, STEP_CROP)) {
            STEP_BRIGHTNESS -> ThemeBuilderStep.Brightness
            else -> ThemeBuilderStep.Crop
        }
        if (uri != null) {
            loadImage(uri)
            return true
        }
        val bytes = editTarget?.let(::reopen)
        if (bytes == null) {
            fail()
            return true
        }
        start(bytes)
        return true
    }

    override fun onSaveInstanceState(outState: Bundle) {
        super.onSaveInstanceState(outState)
        sourceUri?.let { outState.putString(KEY_SOURCE_URI, it.toString()) }
        // The picture was chosen but the user has not framed it yet - there is a
        // URI and nothing else to put back.
        val current = framing ?: return
        outState.putFloat(KEY_CROP_SCALE, current.cropScale)
        outState.putFloat(KEY_CROP_CENTER_X, current.cropCenterX)
        outState.putFloat(KEY_CROP_CENTER_Y, current.cropCenterY)
        outState.putFloat(KEY_TRANSPARENCY, current.transparency)
        outState.putInt(
            KEY_STEP,
            if (current.step == ThemeBuilderStep.Brightness) STEP_BRIGHTNESS else STEP_CROP,
        )
    }

    private fun reopen(target: File): ByteArray? {
        val pkg = ThemeBuilderBridge.openPackage(target) ?: return null
        val bytes = ThemeBuilderBridge.packageImage(pkg) ?: return null
        // The name the theme was created with is carried forward, which is what
        // the legacy editor did. The wizard never shows it, but a package
        // without one is not a package the legacy wizard would have produced.
        title = ThemeBuilderBridge.packageTitle(pkg)
        // The previous framing is restored so that re-editing a theme does not
        // silently discard the crop and the brightness the user chose last time.
        initialTransparency = ThemeBuilderBridge.styleValue(
            pkg,
            ThemeBuilderBridge.KEY_OVERLAY_TRANSPARENCY,
            ThemeBuilderBridge.DEFAULT_TRANSPARENCY,
        )
        initialCropScale = ThemeBuilderBridge.styleValue(
            pkg,
            ThemeBuilderBridge.KEY_CROPPING_SCALE,
            0f,
        )
        initialCropCenter = ThemeBuilderBridge.styleValue(
            pkg,
            ThemeBuilderBridge.KEY_CROPPING_CENTER_X,
            0f,
        ) to ThemeBuilderBridge.styleValue(
            pkg,
            ThemeBuilderBridge.KEY_CROPPING_CENTER_Y,
            0f,
        )
        return bytes
    }

    /**
     * Show the failure notice, and nothing else.
     *
     * Every path that cannot get as far as a decoded picture has to come through
     * here. Setting the flag without composing is not enough: the window stays
     * empty, so the user gets no message at all and no way out but the system
     * Back gesture. Three of the four callers used to do exactly that, and it is
     * invisible in every test that only checks the flag.
     */
    private fun fail() {
        failure = true
        setContent { Wizard() }
    }

    /** Leave without a theme, which is what cancelling the picker also means. */
    private fun leave() {
        setResult(Activity.RESULT_CANCELED)
        finish()
    }

    private fun start(bytes: ByteArray) {
        val built = ThemeBuilderBridge.newModel(bytes)
        val decoded = built?.let(ThemeBuilderBridge::sourceBitmap)
        if (built == null || decoded == null) {
            fail()
            return
        }
        // A new theme is named the way the legacy builder named it; a re-edited
        // one keeps the name it already had.
        val resolved = title ?: ThemeBuilderBridge.defaultTitle(this)
        ThemeBuilderBridge.setTitle(built, resolved)
        title = resolved
        model = built
        bitmap = decoded
        setContent { Wizard() }
    }

    @androidx.compose.runtime.Composable
    private fun Wizard() {
        ModernSettingsTheme {
            val current = model
            val picture = bitmap
            if (current == null || picture == null) {
                FailureNotice()
                return@ModernSettingsTheme
            }
            val keyboardWidth = ThemeBuilderBridge.keyboardWidth(this).coerceAtLeast(1)
            val keyboardHeight = ThemeBuilderBridge.keyboardHeight(this)
            CustomThemeBuilderScreen(
                context = this,
                model = current,
                bitmap = picture,
                previewRatio = ThemeBuilderBridge.previewRatio(this),
                keyboardAspect = keyboardHeight.toFloat() / keyboardWidth,
                initialTransparency = initialTransparency,
                initialCropScale = initialCropScale,
                initialCropCenter = initialCropCenter,
                onCancel = ::leave,
                onSave = ::complete,
                initialStep = initialStep,
                onFraming = { framing = it },
            )
        }
    }

    /**
     * What the user sees when there is nothing to edit.
     *
     * A message alone is a dead end: this activity was opened from the theme
     * list, so the way back has to be on screen rather than left to the system
     * Back gesture. Cancelling is the same outcome as cancelling the picker, so
     * it reports the same result and the caller does nothing.
     */
    @androidx.compose.runtime.Composable
    private fun FailureNotice() {
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(24.dp),
            verticalArrangement = Arrangement.Center,
            horizontalAlignment = Alignment.CenterHorizontally,
        ) {
            Text(
                text = stringResource(
                    if (failure) R.string.modern_theme_builder_error_load
                    else R.string.modern_theme_builder_error_write,
                ),
                style = MaterialTheme.typography.bodyLarge,
                color = MaterialTheme.colorScheme.onSurface,
            )
            Spacer(Modifier.height(16.dp))
            TextButton(onClick = ::leave) {
                Text(stringResource(R.string.modern_theme_builder_cancel))
            }
        }
    }

    /**
     * Reports the package that was written, and in edit mode the one it replaced.
     *
     * The removed name is only reported once the file is really gone, which is
     * the legacy editor's own rule: the bridge repoints slots off that name, and
     * a name that still has a package behind it would leave the theme list with
     * two entries for one theme.
     */
    private fun complete(newName: String) {
        val data = Intent().putExtra(RESULT_NEW_NAME, newName)
        val replaced = editTarget
        if (replaced != null && replaced.name.isNotEmpty() && replaced.delete()) {
            data.putExtra(RESULT_DELETED_NAME, replaced.name)
        }
        setResult(Activity.RESULT_OK, data)
        finish()
    }

    private fun readBytes(uri: Uri): ByteArray? = runCatching {
        contentResolver.openInputStream(uri)?.use { stream ->
            // Bounded read: stop at MAX_IMAGE_BYTES + 1. readBytes() grows the whole stream
            // into memory first, which makes the limit meaningless and OOMs on large images.
            val out = java.io.ByteArrayOutputStream()
            val buffer = ByteArray(8192)
            var total = 0
            while (true) {
                val read = stream.read(buffer)
                if (read < 0) break
                total += read
                if (total > MAX_IMAGE_BYTES) return@use null
                out.write(buffer, 0, read)
            }
            out.toByteArray()
        }
    }.getOrNull()

    companion object {
        /** The package to re-edit, as an absolute path. Absent means "create". */
        const val EXTRA_TARGET = "target_user_image_theme_file_name"

        /** The bare name of the package this activity wrote. */
        const val RESULT_NEW_NAME = "intent_extra_key_new_theme_file_name"

        /** The bare name of the package it removed, when it removed one. */
        const val RESULT_DELETED_NAME = "intent_extra_key_deleted_theme_file_name"

        private const val IMAGE_TYPE = "image/*"

        /** Saved-state keys. Only the framing and the picture's origin, never
         * the decoded bitmap - that is tens of megabytes and a bundle is not
         * the place for it. */
        private const val KEY_SOURCE_URI = "source_uri"
        private const val KEY_CROP_SCALE = "crop_scale"
        private const val KEY_CROP_CENTER_X = "crop_center_x"
        private const val KEY_CROP_CENTER_Y = "crop_center_y"
        private const val KEY_TRANSPARENCY = "transparency"
        private const val KEY_STEP = "step"
        private const val STEP_CROP = 0
        private const val STEP_BRIGHTNESS = 1

        /**
         * A ceiling on the picked picture, well above any phone camera output.
         *
         * The engine downsamples what it is given, so the only thing this
         * prevents is reading a file so large that holding it in memory once is
         * itself the problem.
         */
        private const val MAX_IMAGE_BYTES = 48 * 1024 * 1024

        /**
         * The intent that opens the wizard.
         *
         * [target] is the package to re-edit; leaving it out asks for a new
         * picture. The class is named explicitly rather than resolved, the same
         * way every other Compose host in this module is reached.
         */
        fun intent(context: Context, target: File? = null): Intent =
            Intent()
                .setClassName(context, ModernThemeBuilderActivity::class.java.name)
                .apply { if (target != null) putExtra(EXTRA_TARGET, target.absolutePath) }
    }
}
