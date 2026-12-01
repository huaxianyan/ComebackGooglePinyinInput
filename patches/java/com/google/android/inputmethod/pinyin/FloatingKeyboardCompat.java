package com.google.android.inputmethod.pinyin;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.inputmethodservice.InputMethodService;
import java.lang.ref.WeakReference;
import com.google.android.apps.inputmethod.libs.framework.core.GoogleInputMethodService;
import android.os.Build;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.MotionEvent;
import android.view.ViewTreeObserver;
import android.widget.ImageView;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.FrameLayout;

/**
 * Floating keyboard: the IME reports that it covers nothing and paints a scaled card, so the app
 * keeps its full layout and the keyboard sits on top of it.
 *
 * <p>The reported insets feed back into the window size on this platform: reporting the window's
 * own height makes the window collapse to it. The window is therefore held at full screen height
 * by reporting the screen height, which also lets {@code InputView} stretch itself and keep
 * {@code keyboard_area} at the bottom through its own layout parameters.
 *
 * <p>Scaling is a view transform rather than a relayout. The native key rows size themselves from
 * fixed heights in the theme, so a narrower container would produce narrow keys at the same row
 * height. Scaling both axes keeps the proportions and keeps touch coordinates correct, because
 * the framework inverts the transform before dispatching events.
 *
 * <p>The card position is stored as a fraction of the free range in each axis, separately per
 * orientation, so the same numbers survive a resolution or density change.
 */
public final class FloatingKeyboardCompat {

    private static final String TAG = "FloatingKeyboard";

    private static final String PREFERENCES = "floating_keyboard_preferences";
    private static final String KEY_ENABLED = "enabled";
    private static final String KEY_SCALE = "scale";
    private static final String KEY_IDLE_FADE = "idle_fade";
    private static final String KEY_FOLLOW_PORTRAIT = "follow_portrait_in_landscape";
    private static final String KEY_PORTRAIT_RATIO = "portrait_ratio";
    // Reserved for a future settings screen. Nothing writes them yet; resolveAspect already
    // gives them priority over the follow-portrait switch.
    private static final String KEY_ASPECT_PORTRAIT = "aspect_portrait";
    private static final String KEY_ASPECT_LANDSCAPE = "aspect_landscape";
    private static final float MIN_PORTRAIT_RATIO = 0.5f;
    private static final float MAX_PORTRAIT_RATIO = 3f;
    private static final String KEY_X_FRACTION = "x_fraction_";
    private static final String KEY_Y_FRACTION = "y_fraction_";

    private static final int TABLET_SMALLEST_WIDTH_DP = 600;
    private static final float DEFAULT_SCALE = 0.72f;
    private static final float MIN_SCALE = 0.50f;
    private static final float MAX_SCALE = 0.92f;

    /** Touch strip of the drag handle, measured up from the card's bottom edge. */
    static final int HANDLE_HEIGHT_DP = 20;
    /**
     * Empty strip added below the key rows while the card is floating. The last key row reaches the
     * card's bottom edge, so a handle drawn there would sit on the space bar; the gutter keeps the
     * two apart without changing any key.
     */
    static final int HANDLE_GUTTER_DP = 34;

    private static final float DEFAULT_X_FRACTION = 0.5f;
    private static final float DEFAULT_Y_FRACTION = 1f;
    /** Releasing near the bottom docks the card instead of leaving it hovering mid-screen. */
    /** Hold this long on the handle before it lets go and starts following the finger. */
    private static final long DRAG_LONG_PRESS_MS = 380L;
    /** Pending long press; non-null only between a touch down and its resolution. */
    private static Runnable pendingLongPress;
    /** True while the finger is down but the press has not become a drag yet. */
    private static boolean pendingDrag;
    private static float downRawX;
    private static float downRawY;
    private static int touchSlop = -1;
    /**
     * Releasing this close to the bottom row docks the card. Kept tight so a normal drag never
     * gets pulled down; the card otherwise stays wherever it was dropped.
     */
    private static final float DOCK_THRESHOLD = 0.92f;
    /** How long the card stays fully opaque after the last touch. */
    private static final long IDLE_FADE_DELAY_MS = 5000L;
    /** Alpha the card drops to while idle, so the app behind it stays readable. */
    private static final float IDLE_ALPHA = 0.5f;
    /** Second press must follow the first within this to count as a double tap. */
    private static final long DOUBLE_TAP_MS = 320L;
    /** How long the second press has to be held before edit mode opens. */
    private static final long EDIT_HOLD_MS = 300L;
    /** Fade out gently; it is a background event. */
    private static final long IDLE_FADE_OUT_MS = 320L;
    /** Come back quickly, so the first touch never feels laggy. */
    private static final long IDLE_WAKE_MS = 120L;

    /**
     * Scale currently applied to the keyboard view. {@code setScaleX} requests a layout pass, and
     * that pass calls back into {@link #applyInsets}, so the value is compared before writing.
     */
    private static float appliedScale = -1f;
    /**
     * The card's own shadow ring. It is a child of the card, so the card's transform carries it.
     */
    private static FloatingCardShadow cardShadow;
    /**
     * Re-reads the card's geometry before every frame. Insets only arrive on their own schedule, so
     * a corner drag changed the card's scale while the shadow kept the rectangle from the last
     * insets pass and only caught up on release.
     */
    private static android.view.ViewTreeObserver.OnPreDrawListener cardShadowSync;
    private static View cardShadowArea;
    /** The view the scale was applied to; the service rebuilds its views, and a stale value here
     *  would skip scaling the replacement. */
    private static View scaledView;    private static final Rect lastRegion = new Rect();

    private static FloatingKeyboardHandle handle;
    /** Area whose function layer was last sampled for the handle colour. */
    private static View handleColorSource;
    private static FloatingKeyboardEditView editOverlay;
    /** True while the card is in edit mode: keys frozen, whole card draggable. */
    private static boolean editing;
    /** Time of the last lift inside the drag handle, used for the double tap. */
    private static long lastHandleUp;
    private static boolean armingEdit;
    /** True while a corner square is held; the placement belongs to the finger until release. */
    private static boolean scaling;
    private static float scaleStartFactor;
    private static float scaleStartTx;
    private static float scaleStartTy;
    /** Screen coordinates of the corner that stays put, and its offset inside the view. */
    private static float scaleAnchorX;
    private static float scaleAnchorY;
    private static float scaleAnchorOffX;
    private static float scaleAnchorOffY;
    private static float scaleStartDistance;
    /** Card watched for idleness; null while docked. */
    private static View idleArea;
    private static long lastAccessPointPost;
    /** The most recent target, so a throttled call cannot leave the old state behind. */
    private static boolean lastAccessPointTarget;

    
    private static View watchedDecor;

    private static long lastAccessPointScan;

    private static final android.view.ViewTreeObserver.OnGlobalLayoutListener layoutListener =
            new android.view.ViewTreeObserver.OnGlobalLayoutListener() {
                @Override
                public void onGlobalLayout() {
                    // The card rewrites the handle's bounds on every frame, so layout fires
                    // constantly. A toolbar rebuild does not happen that often; half a second is
                    // plenty and keeps the tree walk off the per-frame path.
                    long now = android.os.SystemClock.uptimeMillis();
                    if (now - lastAccessPointScan < 500L) return;
                    lastAccessPointScan = now;
                    View decor = watchedDecor;
                    if (decor != null) requestAccessPointVisibility(decor, true);
                }
            };
    /**
     * Transparent view covering the window that reports the first touch of every gesture. The key
     * rows consume their own touches, so a listener on the keyboard frame never fires.
     */
    private static View idleProbe;
    /** The area the current idle probe's listener was bound to. */
    private static View idleProbeArea;
    private static boolean idleScheduled;
    private static final android.os.Handler idleHandler =
            new android.os.Handler(android.os.Looper.getMainLooper());
    private static final Runnable fadeOut = new Runnable() {
        @Override
        public void run() {
            idleScheduled = false;
            if (dragging || scaling || editing || idleArea == null) return;
            animateIdleAlpha(IDLE_ALPHA, IDLE_FADE_OUT_MS);
        }
    };
    /** Bottom padding {@code keyboard_area} had before the gutter was applied; -1 until read. */
    private static int baseBottomPadding = -1;
    /** The card the cached bottom padding belongs to. */
    private static java.lang.ref.WeakReference<View> basePaddingArea;
    /** The InputView's own elevation before the floating card suppressed it. */
    private static float baseInputElevation = -1f;
    private static boolean dragging;
    private static float dragDownRawX;
    private static float dragDownRawY;
    private static float dragStartX;
    private static float dragStartY;

    private FloatingKeyboardCompat() {}

    /**
     * Scale the floating card is currently drawn at, or one when the card is not in use.
     *
     * <p>The card is shrunk with a render transform, and a transform never reaches a surface
     * another process draws into. Anything that asks the system for a size therefore has to be
     * divided by this, or it arrives at full size inside a shrunken card.
     */
    public static float currentCardScale(Context context) {
        // The inline suggestion request is built when the input session starts, which can be
        // before or after the scale is applied, so the preference is the authority whenever
        // there is no live value.
        if (appliedScale > 0f && appliedScale < 1f) return appliedScale;
        try {
            if (!preferences(context).getBoolean(KEY_ENABLED, false)) return 1f;
            return scale(context);
        } catch (Throwable unreadable) {
            return 1f;
        }
    }

    public static boolean isEnabled(Context context) {
        return preferences(context).getBoolean(KEY_ENABLED, false);
    }

    /** {@link #KEY_ENABLED} as last written in this process; unknown until the first read. */
    private static boolean cardEnabled;
    private static boolean cardEnabledKnown;

    /**
     * {@link #isEnabled} without the preference lookup, for paths the framework calls many times
     * a frame. {@link #setEnabled} is the only writer, so the two cannot drift apart.
     */
    private static boolean isCardEnabled(Context context) {
        if (!cardEnabledKnown) {
            cardEnabled = isEnabled(context);
            cardEnabledKnown = true;
        }
        return cardEnabled;
    }

    /** Kept separate from {@link #isEnabled}: switching the card off must not forget this choice. */
    static boolean idleFadeEnabled(Context context) {
        return preferences(context).getBoolean(KEY_IDLE_FADE, false);
    }

    public static void setEnabled(Context context, boolean enabled) {
        preferences(context).edit().putBoolean(KEY_ENABLED, enabled).apply();
        cardEnabled = enabled;
        cardEnabledKnown = true;
        if (enabled) {
            // A docked keyboard and a floating card fight over the same insets. Keeping the
            // exclusion in the settings screen alone lets the toolbar entry bypass it and turn
            // both on, so it lives here where every entry point goes through.
            android.content.SharedPreferences system = context.getSharedPreferences(
                    context.getPackageName() + "_preferences", Context.MODE_PRIVATE);
            if (!"0".equals(system.getString("one_handed_mode", "0"))) {
                system.edit().putString("one_handed_mode", "0").apply();
            }
        }
        appliedScale = -1f;
        requestRebuildForToggle();
    }

    static boolean isTablet(Context context) {
        Configuration configuration = context.getResources().getConfiguration();
        return configuration.smallestScreenWidthDp >= TABLET_SMALLEST_WIDTH_DP;
    }

    public static float scale(Context context) {
        float value = preferences(context).getFloat(KEY_SCALE, DEFAULT_SCALE);
        return Math.max(MIN_SCALE, Math.min(MAX_SCALE, value));
    }

    public static void setScale(Context context, float value) {
        float clamped = Math.max(MIN_SCALE, Math.min(MAX_SCALE, value));
        preferences(context).edit().putFloat(KEY_SCALE, clamped).apply();
        appliedScale = -1f;
    }

    private static SharedPreferences preferences(Context context) {
        return context.getSharedPreferences(PREFERENCES, Context.MODE_PRIVATE);
    }

    public static float minCardScale() {
        return MIN_SCALE;
    }

    public static float maxCardScale() {
        return MAX_SCALE;
    }

    /**
     * True while the card is being dragged or resized from the edit handles. Remote surfaces
     * cannot follow the render transform, so nothing should try to fit geometry to it mid-gesture.
     */
    public static boolean isEditing() {
        return editing || scaling;
    }

    /** Told when the card enters or leaves its edit gestures. */
    public interface EditModeListener {
        void onEditModeChanged(boolean editing);
    }

    private static EditModeListener editModeListener;

    public static void setEditModeListener(EditModeListener listener) {
        editModeListener = listener;
    }

    /**
     * Edit gestures only change a render transform, so they never trigger a layout pass. Anything
     * that has to react to them has to be told instead of polling in onLayout.
     */
    private static void dispatchEditMode(boolean active) {
        EditModeListener listener = editModeListener;
        if (listener != null) listener.onEditModeChanged(active);
    }

    /**
     * Called from {@code GoogleInputMethodService.onComputeInsets} after the original calculation.
     * Leaves the original insets untouched when the card is off.
     */
    public static void applyInsets(InputMethodService service, InputMethodService.Insets outInsets) {
        lastInsetsAppliedAtMs = android.os.SystemClock.uptimeMillis();
        // Keep the service reachable for the switch flip below: the access point handler
        // and the settings toggle only get a Context, but a rebuild must reach c() on the
        // service, and the next insets callback that would carry it may be seconds away.
        lastService = new WeakReference<>((GoogleInputMethodService) service);
        cardEnabled = isEnabled(service);
        cardEnabledKnown = true;
        syncInputViewMode(service);
        if (!cardEnabled) {
            resetScale(service);
            unwatchAccessPoints();
            requestAccessPointVisibility(service, false);
            restoreEdgeToEdge(service);
            restoreCardSurface();
            restoreTopHairline();
            Window plainWindow = serviceWindow(service);
            unwatchSeparators(plainWindow == null ? null : plainWindow.getDecorView());
            separatorRoot = null;
            separatorCandidates = null;
            return;
        }
        Window window = serviceWindow(service);
        if (window == null) return;
        View decor = window.getDecorView();
        if (decor == null) return;
        if (separatorGuard == null) {
            // Only needed until the layout listener takes over: from then on the separator is
            // hidden after each layout, which is where the stock code brings it back.
            View lineHost = findKeyboardArea(decor);
            if (lineHost != null) hideTopHairline(lineHost);
        }
        watchSeparators(decor);
        // The toolbar is built lazily and rebuilt when it expands, so a single pass at insets
        // time misses the buttons. Watching layout catches every rebuild.
        watchAccessPoints(decor);
        requestAccessPointVisibility(decor, true);
        dropEdgeToEdge(service, decor);

        // The window's own size, not the display metrics: the card is laid out from portrait
        // resources in landscape, and those metrics describe the portrait screen.
        int screenWidth = decor.getWidth();
        int screenHeight = decor.getHeight();

        if (screenWidth <= 0 || screenHeight <= 0) return;

        outInsets.contentTopInsets = screenHeight;
        outInsets.visibleTopInsets = screenHeight;
        outInsets.touchableInsets = InputMethodService.Insets.TOUCHABLE_INSETS_REGION;

        final float factor = scale(service);
        View area = findKeyboardArea(decor);
        if (area != null) applyAspectWidth(area, decor);
        Rect region = new Rect();
        if (area != null && applyScale(area, factor)) {
            // Position before measuring the region: the translation is part of the view matrix
            // that getGlobalVisibleRect applies, so ordering them the other way reports the
            // card where it used to be.
            applyPosition(decor, area, factor);
            // The stock InputView has an outline provider and elevation, and its drop shadow is
            // the band below the card. That is a view-level shadow, not the window's surface
            // shadow, so it comes off without resizing the window or touching the keyboard
            // layout. Clearing the decor's elevation earlier never reached this view.
            if (area.getParent() instanceof View) {
                View inputView = (View) area.getParent();
                if (inputView.getElevation() != 0f) {
                    if (baseInputElevation < 0f) baseInputElevation = inputView.getElevation();
                    inputView.setElevation(0f);
                }
            }
            // The handle sits inside the card's bottom edge, so the card rectangle already covers
            // it; the region needs no extra strip.
            visualRegion(area, region);
            ensureCardShadow(area, factor);
        }
        if (region.isEmpty()) {
            // The first pass runs before the keyboard frame is laid out. A strip covering the
            // bottom third keeps typing alive for that single pass instead of going dead.
            int top = screenHeight - screenHeight / 3;
            region.set(0, top, screenWidth, screenHeight);
        }
        // The region is interpreted in window coordinates, while getGlobalVisibleRect reports
        // screen coordinates. On a phone the status bar offset is 172 px, which would shift the
        // whole region off the keyboard and let touches fall through to the app.
        int[] decorLocation = new int[2];
        decor.getLocationOnScreen(decorLocation);
        region.offset(-decorLocation[0], -decorLocation[1]);
        outInsets.touchableRegion.set(region);
        // Only when it changes: this runs on every insets pass and would otherwise fill the log.
        if (!region.equals(lastRegion)) {
            lastRegion.set(region);
            Log.i(TAG, "scale=" + factor + " region=" + region.toShortString()
                    + " screen=" + screenWidth + "x" + screenHeight);
        }
        scheduleHandle(decor, area, factor);
        // The fade switch can be flipped while the keyboard is away, and nothing would then
        // reschedule the idle timer. Check on every insets pass so the card comes back to full
        // opacity as soon as the switch is off, whether it was faded out or mid-fade.
        if (!idleFadeEnabled(service)) {
            idleScheduled = false;
            idleHandler.removeCallbacks(fadeOut);
            // Restore directly, not with an animation: this runs on every insets pass, and
            // restarting the animator each frame would never let it reach full opacity.
            restoreOpaque();
        }
    }

    /**
     * The handle is added on the next frame. Adding a view from inside
     * {@code onComputeInsets} makes the platform drop the touchable region it was just given,
     * which silently turns the card into a hole that passes touches through to the app.
     */
    private static void scheduleHandle(final View decor, final View area, final float factor) {
        if (area == null) return;
        decor.post(new Runnable() {
            @Override
            public void run() {
                if (!isEnabled(decor.getContext())) {
                    dropFloatingChrome();
                    return;
                }
                // The card can be replaced between the post and this run. Using the captured view
                // then puts the handle next to a card that is no longer on screen.
                if (!area.isAttachedToWindow() || findKeyboardArea(decor) != area) return;
                ensureHandle(decor, area, factor);
            }
        });
    }

    /**
     * Takes down everything floating-only: edit overlay, handle, idle probe.
     *
     * <p>Edit mode belongs to the floating card, so switching floating off ends it. The insets
     * path already goes through {@link #resetScale}, but a layout pass that gives up early
     * would otherwise leave an edit overlay and a handle behind.
     */
    private static void dropFloatingChrome() {
        if (editing) dispatchEditMode(false);
        editing = false;
        dragging = false;
        scaling = false;
        armingEdit = false;
        idleHandler.removeCallbacks(enterEditRunnable);
        removeEditOverlay();
        removeHandle();
        removeIdleProbe();
        restoreInputElevation();
        removeCardShadow();
    }

    /** Restores the elevation the docked InputView had before the floating card suppressed it. */
    private static void restoreInputElevation() {
        if (baseInputElevation < 0f) return;
        View area = scaledView != null ? scaledView : cardShadowArea;
        if (area != null && area.getParent() instanceof View) {
            ((View) area.getParent()).setElevation(baseInputElevation);
        }
        baseInputElevation = -1f;
    }

    /** Puts everything back, otherwise the docked insets would clip a card or a stray handle. */
    private static void resetScale(InputMethodService service) {
        dragging = false;
        scaling = false;
        editing = false;
        armingEdit = false;
        idleHandler.removeCallbacks(enterEditRunnable);
        removeHandle();
        removeEditOverlay();
        removeIdleProbe();
        // Put the docked keyboard's own shadow back, and drop the floating one with its pre-draw
        // listener; otherwise the docked keyboard keeps the flat look and an extra per-frame pass.
        restoreInputElevation();
        removeCardShadow();
        restoreAspectWidthFromService(service);
        if (appliedScale == 1f && scaledView == null) return;
        appliedScale = 1f;
        scaledView = null;
        Window window = serviceWindow(service);
        if (window == null) return;
        View decor = window.getDecorView();
        if (decor == null) return;
        View area = findKeyboardArea(decor);
        if (area == null) return;
        area.setScaleX(1f);
        area.setScaleY(1f);
        area.setTranslationX(0f);
        area.setTranslationY(0f);
        applyGutter(area, false);
    }

    /**
     * Hides the one-handed shortcut inside the toolbar the left chevron opens.
     *
     * <p>The two modes fight over the same insets, so switching one on already switches the other
     * off. Leaving that shortcut reachable inside the floating card would let the toolbar switch
     * one-handed mode back on behind the settings page's back, and the card would then be fighting
     * a docked layout for the same space.
     */
    /**
     * Queues the visibility change instead of doing it inside the insets pass.
     *
     * <p>Insets are computed while the window is being laid out, and a toolbar child flipping to
     * {@code GONE} there asks for another layout from inside the current one. On this keyboard that
     * recursion ended with the card never being rescaled at all. Posting moves the change to the
     * next message, and the flag keeps a queue from building up.
     */
    private static void requestAccessPointVisibility(InputMethodService service, boolean hidden) {
        Window window = serviceWindow(service);
        if (window == null) return;
        View decor = window.getDecorView();
        if (decor == null) return;
        requestAccessPointVisibility(decor, hidden);
    }

    private static void requestAccessPointVisibility(final View decor, final boolean hidden) {
        // Rate limit by timestamp, not by a pending flag: a post that never runs would leave the
        // flag stuck and the shortcuts hidden forever after the card is switched off.
        long now = android.os.SystemClock.uptimeMillis();
        // Only a repeat of the same request is throttled. The card flipping on and off within the
        // window asks for opposite states, and dropping that would leave the shortcuts stuck:
        // turning the card off removes the layout listener that would have corrected them.
        if (now - lastAccessPointPost < 50L && hidden == lastAccessPointTarget) return;
        lastAccessPointPost = now;
        lastAccessPointTarget = hidden;
        decor.post(new Runnable() {
            @Override
            public void run() {
                try {
                    setOneHandedAccessPointHidden(decor, hidden);
                } catch (Throwable ignored) {
                    // Hiding a toolbar shortcut must never take the card down with it.
                }
            }
        });
    }

    private static void watchAccessPoints(final View decor) {
        if (watchedDecor == decor) return;
        unwatchAccessPoints();
        watchedDecor = decor;
        decor.getViewTreeObserver().addOnGlobalLayoutListener(layoutListener);
    }

    private static void unwatchAccessPoints() {
        final View decor = watchedDecor;
        if (decor == null) return;
        watchedDecor = null;
        decor.getViewTreeObserver().removeOnGlobalLayoutListener(layoutListener);
    }

    /**
     * The one-handed shortcuts answer to three different descriptions, and which one is present
     * depends on the current mode: left and right while docked, "exit" while one-handed. None of
     * them matches {@code one_handed_access_point_content_desc}, which labels the panel entry.
     */
    private static final String[] ONE_HANDED_LABELS = {
            // The bar's own entry. It reads "One handed mode", not any of the three below, which
            // is why the shortcut stayed visible however the card was toggled.
            "one_handed_access_point_content_desc",
            "left_handed_content_desc",
            "right_handed_content_desc",
            "expand_keyboard_content_desc",
    };

    private static void setOneHandedAccessPointHidden(View decor, boolean hidden) {
        Context context = decor.getContext();
        String[] labels = new String[ONE_HANDED_LABELS.length];
        int found = 0;
        for (String name : ONE_HANDED_LABELS) {
            int id = context.getResources().getIdentifier(name, "string", context.getPackageName());
            if (id != 0) labels[found++] = context.getString(id);
        }
        if (found == 0) return;
        if (found < labels.length) {
            String[] trimmed = new String[found];
            System.arraycopy(labels, 0, trimmed, 0, found);
            labels = trimmed;
        }
        setAccessPointVisibility(decor, labels, hidden);
    }

    private static void setAccessPointVisibility(View view, String[] labels, boolean hidden) {
        CharSequence description = view.getContentDescription();
        if (description != null) {
            String text = description.toString();
            for (String label : labels) {
                if (label.equals(text)) {
                    int target = hidden ? View.GONE : View.VISIBLE;
                    if (view.getVisibility() != target) view.setVisibility(target);
                    break;
                }
            }
        }
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int i = 0; i < group.getChildCount(); i++) {
                setAccessPointVisibility(group.getChildAt(i), labels, hidden);
            }
        }
    }

    private static void scheduleIdleFade(final View area) {
        idleArea = area;
        if (!idleFadeEnabled(area.getContext())) {
            // Turning the switch off must bring the card back even after the fade has finished:
            // by then idleScheduled is already false, so gating on it would leave the card dim.
            idleScheduled = false;
            idleHandler.removeCallbacks(fadeOut);
            restoreOpaque();
            return;
        }
        if (idleScheduled) return;
        idleScheduled = true;
        idleHandler.postDelayed(fadeOut, IDLE_FADE_DELAY_MS);
    }

    /** Restarts the countdown on user input. Layout passes only arm it once, never re-arm it. */
    private static void rearmIdleFade(final View area) {
        if (!idleFadeEnabled(area.getContext())) {
            // The switch is off: restore through the probe's own area, which is still valid even
            // when the cached idleArea points at a view that has since been replaced.
            idleScheduled = false;
            idleHandler.removeCallbacks(fadeOut);
            setOpaque(area);
            setOpaque(handle);
            return;
        }
        idleArea = area;
        idleScheduled = true;
        idleHandler.removeCallbacks(fadeOut);
        idleHandler.postDelayed(fadeOut, IDLE_FADE_DELAY_MS);
    }

    private static void wakeIdle() {
        idleScheduled = false;
        idleHandler.removeCallbacks(fadeOut);
        animateIdleAlpha(1f, IDLE_WAKE_MS);
    }

    /**
     * Cross-fades the card and the handle together. {@code animate()} cancels whatever was running
     * on that view, so a touch that lands mid-fade reverses it from wherever it got to.
     */
    private static void animateIdleAlpha(float target, long duration) {
        fadeAlpha(idleArea, target, duration);
        fadeAlpha(handle, target, duration);
    }

    /** Cancels any fade animation and puts the card back to full opacity at once. */
    private static void restoreOpaque() {
        setOpaque(idleArea);
        setOpaque(handle);
    }

    private static void setOpaque(View view) {
        if (view == null) return;
        view.animate().cancel();
        if (view.getAlpha() != 1f) view.setAlpha(1f);
    }

    private static void fadeAlpha(View view, float target, long duration) {
        if (view == null) return;
        if (view.getAlpha() == target) {
            view.animate().cancel();
            return;
        }
        view.animate().alpha(target).setDuration(duration).start();
    }

    /**
     * Watches the whole window for touches without taking any of them: returning {@code false}
     * makes the frame continue down the tree to the key that was actually hit.
     */
    private static void attachIdleProbe(ViewGroup host, final View area) {
        // Rebind when the card was replaced under the same host, otherwise the probe keeps
        // reporting touches for a view that is no longer on screen.
        if (idleProbe != null && idleProbe.getParent() == host && idleProbeArea == area) return;
        if (idleProbe != null && idleProbe.getParent() instanceof ViewGroup) {
            ((ViewGroup) idleProbe.getParent()).removeView(idleProbe);
        }
        View probe = new View(host.getContext());
        probe.setLayoutParams(new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        probe.setOnTouchListener(new View.OnTouchListener() {
            @Override
            public boolean onTouch(View view, MotionEvent event) {
                switch (event.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN:
                        wakeIdle();
                        // A non-clickable view never receives the UP of this gesture, so the
                        // countdown is restarted here instead of on release.
                        rearmIdleFade(area);
                        break;
                    case MotionEvent.ACTION_UP:
                    case MotionEvent.ACTION_CANCEL:
                        scheduleIdleFade(area);
                        break;
                    default:
                        break;
                }
                // Never consume: the keyboard below must receive the same stream.
                return false;
            }
        });
        host.addView(probe);
        idleProbe = probe;
        idleProbeArea = area;
    }

    private static void removeIdleProbe() {
        wakeIdle();
        if (idleArea != null) {
            idleArea.animate().cancel();
            idleArea.setAlpha(1f);
        }
        if (handle != null) {
            handle.animate().cancel();
            handle.setAlpha(1f);
        }
        if (idleProbe != null && idleProbe.getParent() instanceof ViewGroup) {
            ((ViewGroup) idleProbe.getParent()).removeView(idleProbe);
        }
        idleProbe = null;
        idleProbeArea = null;
        idleArea = null;
    }

    /**
     * Reserves (or releases) the strip the handle is drawn in. Written through
     * {@code setPadding} on the keyboard area rather than a child view so the key rows keep their
     * own heights and only move up by the gutter.
     */
    private static void applyGutter(View area, boolean enabled) {
        // The baseline belongs to one card. A new card (theme change, orientation) has its own
        // native padding, and reusing the old baseline would offset every row by the difference.
        View baselineOwner = basePaddingArea != null ? basePaddingArea.get() : null;
        if (baseBottomPadding < 0 || baselineOwner != area) {
            // A card we have not touched yet still reports its native padding, so this read is
            // the baseline for it.
            basePaddingArea = new java.lang.ref.WeakReference<>(area);
            baseBottomPadding = area.getPaddingBottom();
        }
        int target = baseBottomPadding;
        if (enabled) target += Math.round(HANDLE_GUTTER_DP * density(area));
        if (area.getPaddingBottom() == target) return;
        area.setPadding(
                area.getPaddingLeft(),
                area.getPaddingTop(),
                area.getPaddingRight(),
                target);
    }

    /** Returns false when the view has no size yet, so the caller can fall back. */
    /**
     * Narrows the keyboard so its width follows an aspect ratio instead of the window.
     *
     * <p>A ratio of zero means "leave it alone": the view keeps {@code MATCH_PARENT} and the stock
     * layout fills the window, which is what every user got before this existed. Only the floating
     * card narrows; the docked keyboard never reaches this code.
     */
    private static void applyAspectWidth(View area, View decor) {
        Context context = area.getContext();
        int height = area.getHeight();
        if (height <= 0) return;
        // Orientation comes from the window geometry, not from a Configuration: the card's context
        // carries a portrait override while the card is on, and the application context inherits it,
        // so every configuration-based check answers portrait and the width never gets limited.
        boolean portrait = decor.getHeight() >= decor.getWidth();
        float ratio = resolveAspect(context, portrait);
        if (ratio <= 0f) {
            // Record the portrait shape while it is still untouched. Reading it back after the
            // width changes would store the narrowed width, and the ratio would shrink on every
            // pass until the card collapsed.
            if (portrait) rememberPortraitRatio(context, area);
            restoreAspectWidth(area);
            return;
        }
        ViewGroup.LayoutParams params = area.getLayoutParams();
        if (params == null) return;
        int width = Math.round(height * ratio);
        int available = area.getRootView().getWidth();
        if (available > 0 && width > available) width = available;
        if (params.width == width) return;
        params.width = width;
        if (params instanceof android.widget.FrameLayout.LayoutParams) {
            android.widget.FrameLayout.LayoutParams frame =
                    (android.widget.FrameLayout.LayoutParams) params;
            if (gravityBeforeNarrow == UNSPECIFIED_GRAVITY) gravityBeforeNarrow = frame.gravity;
            frame.gravity = android.view.Gravity.CENTER_HORIZONTAL | android.view.Gravity.BOTTOM;
        }
        area.setLayoutParams(params);
    }

    /**
     * The three layers, in order: a custom ratio wins, then the landscape-follows-portrait switch,
     * then the stock full-width layout. Portrait has no switch of its own yet, so it always returns
     * zero and keeps the stock shape.
     */
    private static float resolveAspect(Context context, boolean portrait) {
        SharedPreferences prefs = preferences(context);
        float custom = prefs.getFloat(portrait ? KEY_ASPECT_PORTRAIT : KEY_ASPECT_LANDSCAPE, 0f);
        if (custom > 0f) return custom;
        if (portrait) return 0f;
        if (!prefs.getBoolean(KEY_FOLLOW_PORTRAIT, false)) return 0f;
        float stored = prefs.getFloat(KEY_PORTRAIT_RATIO, 0f);
        // A landscape-shaped value means it was recorded before orientation came from the window
        // geometry; using it would make the landscape card exactly screen-wide. Ignore it and let
        // the next portrait pass write a correct one.
        return stored >= MIN_PORTRAIT_RATIO && stored <= MAX_PORTRAIT_RATIO ? stored : 0f;
    }

    /**
     * Stores the portrait card's own width-to-height ratio, measured before anything narrows it.
     *
     * <p>Landscape cannot read portrait's layout, so the value has to be captured while the
     * keyboard is actually laid out that way. Measuring beats deriving it from dimen resources: the
     * card height carries several layers of padding on top of {@code keyboard_height}, and adding
     * them up by hand drifts on devices with a different padding set.
     */
    private static void rememberPortraitRatio(Context context, View area) {
        ViewGroup.LayoutParams params = area.getLayoutParams();
        if (params != null && params.width != ViewGroup.LayoutParams.MATCH_PARENT) return;
        int width = area.getWidth();
        int height = area.getHeight();
        if (width <= 0 || height <= 0) return;
        float ratio = width / (float) height;
        SharedPreferences prefs = preferences(context);
        if (Math.abs(prefs.getFloat(KEY_PORTRAIT_RATIO, 0f) - ratio) < 0.001f) return;
        prefs.edit().putFloat(KEY_PORTRAIT_RATIO, ratio).apply();
    }

    /**
     * Screen orientation from the display rotation.
     *
     * <p>Not from a {@code Configuration}: once the service hands out portrait resources the
     * configuration answers portrait for the whole process and every check here would agree with
     * itself instead of with the device.
     */
    private static boolean isPortrait(Context context) {
        try {
            android.view.WindowManager manager = (android.view.WindowManager)
                    context.getSystemService(Context.WINDOW_SERVICE);
            if (manager != null && manager.getDefaultDisplay() != null) {
                int rotation = manager.getDefaultDisplay().getRotation();
                return rotation == android.view.Surface.ROTATION_0
                        || rotation == android.view.Surface.ROTATION_180;
            }
        } catch (Throwable ignored) {
            // Fall through to the configuration when the display is unavailable.
        }
        return context.getResources().getConfiguration().orientation
                == android.content.res.Configuration.ORIENTATION_PORTRAIT;
    }

    /**
     * The keyboard is built from its own {@code res/xml} layout and dimensions, and that work reads
     * the service resources rather than the input view's. Swapping only the view context therefore
     * left the header, the bottom row and the shortcut column at landscape sizes. Returning portrait
     * resources from the service itself makes both paths agree.
     */
    public static android.content.res.Resources resourcesFor(
            Context context, android.content.res.Resources base) {
        if (context == null || base == null) return base;
        // The cache is keyed on the configuration it was built from, not just on the context:
        // the service outlives every configuration change, so night mode, font scale, density or
        // a navigation-mode switch would otherwise keep answering from the first landscape.
        Configuration current = base.getConfiguration();
        if (cachedResources != null && cachedContext != null
                && cachedContext.get() == context && current.equals(cachedBase)) {
            return cachedResources;
        }
        if (!isCardEnabled(context) || isPortrait(context)) return base;
        android.content.res.Configuration portrait = new Configuration(current);
        portrait.orientation = android.content.res.Configuration.ORIENTATION_PORTRAIT;
        int shortSide = Math.min(portrait.screenWidthDp, portrait.screenHeightDp);
        int longSide = Math.max(portrait.screenWidthDp, portrait.screenHeightDp);
        portrait.screenWidthDp = shortSide;
        portrait.screenHeightDp = longSide;
        cachedResources = context.createConfigurationContext(portrait).getResources();
        cachedBase = current;
        cachedContext = new java.lang.ref.WeakReference<>(context);
        return cachedResources;
    }

    private static android.content.res.Resources cachedResources;
    private static Configuration cachedBase;
    private static java.lang.ref.WeakReference<Context> cachedContext;

    /**
     * The context the input view is inflated with.
     *
     * Landscape normally loads {@code values-land}: shorter dimensions, different header weights and
     * a narrower candidate strip. That is why the card's candidate row and shortcuts do not sit
     * where they do in portrait even when the aspect ratio matches. Inflating with a portrait
     * configuration loads the same dimensions the portrait keyboard uses, so the card is identical
     * in both orientations instead of merely similar.
     *
     * Returns the original context unless the floating card is on and the screen is landscape, so a
     * docked landscape keyboard keeps its own layout.
     */
    public static Context portraitInflateContext(Context context) {
        boolean portraitNow = isPortrait(context);
        boolean card = context != null && isCardEnabled(context) && !portraitNow;
        inputViewInflatedPortrait = portraitNow;
        inputViewInPortraitMode = card;
        inputViewInPortraitModeSet = true;
        if (!card) return context;
        android.content.res.Configuration portrait =
                new Configuration(context.getResources().getConfiguration());
        portrait.orientation = android.content.res.Configuration.ORIENTATION_PORTRAIT;
        int shortSide = Math.min(portrait.screenWidthDp, portrait.screenHeightDp);
        int longSide = Math.max(portrait.screenWidthDp, portrait.screenHeightDp);
        portrait.screenWidthDp = shortSide;
        portrait.screenHeightDp = longSide;
        return new PortraitResourcesContext(context, portrait);
    }

    /**
     * Keeps the service theme and swaps only the resources.
     *
     * <p>{@code createConfigurationContext} builds a fresh {@code ContextImpl} whose theme falls
     * back to the application theme, and the keyboard's own attributes then fail to resolve
     * during inflation. Wrapping instead inherits the theme through {@code ContextThemeWrapper}
     * and overrides {@link #getResources()} alone.
     */
    private static final class PortraitResourcesContext
            extends android.view.ContextThemeWrapper {
        private final android.content.res.Configuration configuration;
        private android.content.res.Resources resources;

        PortraitResourcesContext(Context base, android.content.res.Configuration configuration) {
            super(base, 0);
            this.configuration = configuration;
        }

        @Override
        public android.content.res.Resources getResources() {
            if (resources == null) {
                resources = getBaseContext()
                        .createConfigurationContext(configuration)
                        .getResources();
            }
            return resources;
        }
    }

    private static final int UNSPECIFIED_GRAVITY = Integer.MIN_VALUE;
    private static int gravityBeforeNarrow = UNSPECIFIED_GRAVITY;

    private static void restoreAspectWidth(View area) {
        ViewGroup.LayoutParams params = area.getLayoutParams();
        if (params == null || params.width == ViewGroup.LayoutParams.MATCH_PARENT) return;
        params.width = ViewGroup.LayoutParams.MATCH_PARENT;
        if (params instanceof android.widget.FrameLayout.LayoutParams
                && gravityBeforeNarrow != UNSPECIFIED_GRAVITY) {
            ((android.widget.FrameLayout.LayoutParams) params).gravity = gravityBeforeNarrow;
            gravityBeforeNarrow = UNSPECIFIED_GRAVITY;
        }
        area.setLayoutParams(params);
    }

    /**
     * Restores the full width when the card goes away. The guard inside {@link #resetScale} returns
     * early when nothing was scaled, so this has to run before it: narrowing leaves the scale
     * untouched, and a guarded exit would keep the docked keyboard narrow.
     */
    private static void restoreAspectWidthFromService(InputMethodService service) {
        Window window = serviceWindow(service);
        if (window == null) return;
        View decor = window.getDecorView();
        if (decor == null) return;
        View area = findKeyboardArea(decor);
        if (area != null) restoreAspectWidth(area);
    }

    /** Tag {@code EdgeToEdgeCompat} gives the full-width strip it keeps under the keyboard. */
    private static final String NAVIGATION_FRAME_TAG = "ime-navigation-frame";
    private static final String TOP_SEPARATOR_TAG =
            ".divider.horizontal.top.for-keyboard-base-area";
    /**
     * Called from {@code NavigationBarCompat.apply}. The stock code paints the navigation bar in
     * the keyboard colour on every keyboard-strip change, which would put that colour back under
     * the card each time.
     *
     * @return true when this class has styled the bar for the card and the caller must stop
     */
    public static boolean ownNavigationBar(InputMethodService service) {
        if (!isCardEnabled(service)) return false;
        Window window = serviceWindow(service);
        if (window != null) styleNavBarForCard(window);
        return true;
    }

    /**
     * Transparent plus the system contrast guard: the system then backs the buttons with a neutral
     * translucent scrim instead of keyboard colour. The window itself still reaches behind the
     * buttons. It has to: while the IME window is visible at the bottom of the screen the system
     * takes the button appearance from it, whatever it overlaps, and a dark keyboard asks for
     * light buttons. Lifting the window above the bar leaves those buttons drawn by the app's
     * theme, light on light for most apps.
     *
     * <p>{@code EdgeToEdgeCompat} had switched the guard off; the strip it drew replaced it.
     */
    private static void styleNavBarForCard(Window window) {
        if (window.getNavigationBarColor() != android.graphics.Color.TRANSPARENT) {
            window.setNavigationBarColor(android.graphics.Color.TRANSPARENT);
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) window.setNavigationBarContrastEnforced(true);
    }

    public static boolean suspendEdgeToEdge(View root) {
        if (root == null || !isCardEnabled(root.getContext())) return false;
        View frame = root.findViewWithTag(NAVIGATION_FRAME_TAG);
        if (frame != null && frame.getVisibility() != View.GONE) frame.setVisibility(View.GONE);
        View area = findKeyboardArea(root);
        if (area != null) zeroBottomMargin(area);
        return true;
    }

    private static void zeroBottomMargin(View area) {
        ViewGroup.LayoutParams params = area.getLayoutParams();
        if (!(params instanceof ViewGroup.MarginLayoutParams)) return;
        ViewGroup.MarginLayoutParams margin = (ViewGroup.MarginLayoutParams) params;
        if (margin.bottomMargin == 0) return;
        margin.bottomMargin = 0;
        area.setLayoutParams(params);
    }

    /** Per-insets pass: idempotent, and cheap once everything is already in place. */
    private static void dropEdgeToEdge(InputMethodService service, View decor) {
        Window window = serviceWindow(service);
        if (window != null) styleNavBarForCard(window);
        View frame = decor.findViewWithTag(NAVIGATION_FRAME_TAG);
        if (frame != null && frame.getVisibility() != View.GONE) frame.setVisibility(View.GONE);
        View area = findKeyboardArea(decor);
        if (area != null) zeroBottomMargin(area);
    }

    private static void restoreEdgeToEdge(InputMethodService service) {
        Window window = serviceWindow(service);
        if (window == null || window.getDecorView() == null) return;
        View frame = window.getDecorView().findViewWithTag(NAVIGATION_FRAME_TAG);
        if (frame == null || frame.getVisibility() == View.VISIBLE) return;
        frame.setVisibility(View.VISIBLE);
        // The listener brings the keyboard margin, the contrast setting and the bar colour back,
        // but only on a dispatch, and it has no reason to dispatch on its own while idle.
        window.getDecorView().requestApplyInsets();
    }

    /** Hands out the pending request after {@link #applyInsets} has just refreshed it. */
    public static boolean consumeInputViewRebuild() {
        if (!rebuildPending) return false;
        rebuildPending = false;
        return true;
    }

    /** True while the input view was inflated with portrait resources, i.e. for the card. */
    private static boolean inputViewInPortraitMode;
    /** The screen orientation when the input view was inflated. */
    private static boolean inputViewInflatedPortrait;
    private static boolean inputViewInPortraitModeSet;
    private static boolean rebuildPending;

    private static java.lang.ref.WeakReference<GoogleInputMethodService> lastService;

    private static Bitmap snapshotBitmap;

    private static boolean snapshotPortrait;

    private static long snapshotTakenAtMs;

    private static ImageView snapshotCover;

    private static int snapshotPreDraws;

    private static long lastInsetsAppliedAtMs;

    private static long lastToggleRequestMs;

    /**
     * Flipping the switch only writes preferences; the rebuild used to wait for the next
     * insets callback or focus change, both of which can be seconds away on a quietly
     * displayed keyboard, so the toggle then looked dead. Post the rebuild directly: the
     * service reference comes from the last insets pass, and a short debounce keeps rapid
     * double taps from queueing two identical rebuilds. Misses degrade to the old
     * behavior (the pending flag is still consumed by the regular paths).
     */
    public static void requestRebuildForToggle() {
        GoogleInputMethodService service = lastService == null ? null : lastService.get();
        if (service == null || rebuildPending) return;
        long now = android.os.SystemClock.uptimeMillis();
        if (now - lastToggleRequestMs < 500L) return;
        lastToggleRequestMs = now;
        // Capture here, inside this insets pass, not inside c(): the draw holds the main
        // thread for several milliseconds, and when it ran at the head of the rebuild the
        // window shrink that follows setInputView was split across two frames, showing the
        // docked keyboard for one frame at the top of the screen.
        rebuildPending = true;
        // Counts as the request for debounce purposes: consumeInputViewRebuild clears the
        // pending flag before the new view exists, and without this the next insets pass
        // asks for a second rebuild of the same toggle.
        lastRebuildRequestMs = now;
        captureSnapshot(service);
        FloatingRebuild.request(service);
    }
    private static long lastRebuildRequestMs;

    /**
     * Flags a rebuild whenever the mode the input view was inflated for stops matching the
     * setting. A landscape card inflated before the switch was flipped keeps the landscape header
     * and candidate strip; a docked keyboard inflated for the card keeps portrait dimensions.
     * The screen orientation counts as well: a view inflated in portrait and kept while the
     * keyboard was hidden comes back stretched over the landscape window at portrait dimensions.
     */
    private static void syncInputViewMode(InputMethodService service) {
        if (rebuildPending) return;
        boolean portraitNow = isPortrait(service);
        boolean wantPortrait = isCardEnabled(service) && !portraitNow;
        if (inputViewInPortraitModeSet && wantPortrait == inputViewInPortraitMode
                && portraitNow == inputViewInflatedPortrait) {
            return;
        }
        // A rebuild that somehow does not reach onCreateInputView would otherwise be requested
        // on every frame. The rate limit turns that into a retry every couple of seconds.
        long now = android.os.SystemClock.uptimeMillis();
        if (now - lastRebuildRequestMs < 2000L) return;
        lastRebuildRequestMs = now;
        rebuildPending = true;
    }

    /**
     * Runs {@link #syncInputViewMode} and hands out the pending request, once. Called from
     * {@code onStartInputView}, before the window is up.
     */
    public static boolean takeInputViewRebuild(InputMethodService service) {
        lastService = new WeakReference<>((GoogleInputMethodService) service);
        syncInputViewMode(service);
        if (!rebuildPending) return false;
        rebuildPending = false;
        return true;
    }

    private static boolean applyScale(View area, float factor) {
        int width = area.getWidth();
        int height = area.getHeight();
        if (width <= 0 || height <= 0) return false;
        applyGutter(area, true);
        // Insets come in on every frame. While a corner is held the size belongs to the finger,
        // so a preference that has not been written yet must not pull the card back.
        if (scaling || editing) factor = appliedScale;
        // The pivot follows the card's size. The gutter padding and the portrait width limit both
        // resize the view after the first pass, and a pivot left at the old size made every corner
        // anchor drag the whole card sideways instead of holding the opposite corner.
        if (area.getPivotX() != width / 2f) area.setPivotX(width / 2f);
        if (area.getPivotY() != height) area.setPivotY(height);
        if (appliedScale != factor || scaledView != area) {
            appliedScale = factor;
            scaledView = area;
            area.setScaleX(factor);
            area.setScaleY(factor);
        }
        return true;
    }

    /**
     * Turns the stored fractions into a translation. The untranslated card sits centred at the
     * bottom, so the fractions describe how far it has been pulled from there.
     */
    private static boolean applyPosition(View decor, View area, float factor) {
        if (dragging || scaling || editing || factor <= 0f) return false;
        float[] range = freeRange(decor, area, factor);
        if (range == null) return false;
        float translateX = xFraction(decor.getContext()) * range[0]
                - horizontalAnchor(decor, area, factor);
        float translateY = (yFraction(decor.getContext()) - 1f) * range[1]
                + verticalAnchor(decor);
        boolean moved = area.getTranslationX() != translateX || area.getTranslationY() != translateY;
        if (area.getTranslationX() != translateX) area.setTranslationX(translateX);
        if (area.getTranslationY() != translateY) area.setTranslationY(translateY);
        return moved;
    }

    /**
     * Where the card's left edge sits before the placement offset is added.
     *
     * <p>The card is centred in the window and scales around its own centre, so its left edge
     * lands at {@code (window - card) / 2 + card * (1 - factor) / 2}. A full-width card reduces
     * that to {@code (1 - factor) * window / 2}, which is what this used to be hard-coded to. A
     * narrowed card does not: the centred position no longer starts at zero, and using the old
     * formula left the card short of the screen edge by {@code (window - card) * factor / 2}.
     */
    private static float horizontalAnchor(View decor, View area, float factor) {
        float card = area.getWidth();
        float window = decor.getWidth();
        return (window - card) / 2f + card * (1f - factor) / 2f;
    }

    /** {free horizontal travel, free vertical travel} in pixels, or null before layout. */
    /**
     * Height of the navigation bar inside the keyboard window.
     *
     * <p>The floating card is laid out to the very bottom of the window, which sits behind the
     * navigation bar. Its drag handle is drawn in the gutter along the bottom edge, so at the
     * lowest position the handle is covered by the system navigation buttons and cannot be
     * grabbed at all: the card could be opened there and never moved again. Lifting the whole
     * travel range above the bar keeps the handle reachable.
     */
    private static int bottomInset(View decor) {
        if (decor == null) return 0;
        android.view.WindowInsets insets = decor.getRootWindowInsets();
        if (insets == null) return 0;
        if (android.os.Build.VERSION.SDK_INT >= 30) {
            return insets.getInsets(android.view.WindowInsets.Type.navigationBars()).bottom;
        }
        return insets.getSystemWindowInsetBottom();
    }

    /** Resting offset: the card never sinks below the navigation bar. */
    private static float verticalAnchor(View decor) {
        return -bottomInset(decor);
    }

    private static float[] freeRange(View decor, View area, float factor) {
        int width = decor.getWidth();
        int height = decor.getHeight();
        int areaWidth = area.getWidth();
        int areaHeight = area.getHeight();
        if (width <= 0 || height <= 0 || areaWidth <= 0 || areaHeight <= 0) return null;
        return new float[] {
                Math.max(1f, width - areaWidth * factor),
                Math.max(1f, height - areaHeight * factor - bottomInset(decor)),
        };
    }

    private static void ensureHandle(View decor, View area, float factor) {
        // In edit mode the card is dragged directly; a handle would only get in the way.
        if (editing) return;
        // "Nothing to drag" is about the card not reaching the window edge, not about the scale
        // alone: a narrowed card can sit at scale 1 and still travel, so check the real extent.
        if (factor >= 1f && area.getWidth() >= decor.getWidth()) {
            removeHandle();
            return;
        }
        ViewGroup host = handleHost(decor, area);
        if (host == null) return;
        int handleHeight = Math.round(HANDLE_HEIGHT_DP * density(decor));
        if (handle == null || handle.getParent() != host) {
            removeHandle();
            handle = new FloatingKeyboardHandle(decor.getContext());
            handle.setLayoutParams(new FrameLayout.LayoutParams(0, handleHeight));
            host.addView(handle);
            handle.bringToFront();
            if (android.os.Build.VERSION.SDK_INT >= 21) {
                // The keyboard frame is a sibling; without a higher elevation it swallows the
                // touch.
                handle.setElevation(handleHeight);
            }
        }
        attachIdleProbe(host, area);
        scheduleIdleFade(area);
        updateHandleBounds(host, area, handleHeight);
        // The function keys can be unsized on the first pass, in which case the grey stays and the
        // sample is retried on the next layout instead of caching a miss.
        if (handle != null && handleColorSource != area) {
            int layerColor = functionLayerColor(area);
            int layerColorFill = functionLayerFill(area);
            if (layerColor != 0) {
                handle.setBarColor(layerColor);
                handleColorSource = area;
            }
            if (layerColorFill != 0) paintCardSurface(area, layerColorFill);
        }
        hideTopHairline(area);
    }

    /** The area whose background this class replaced, or null. */
    private static View surfaceSource;
    private static android.graphics.drawable.Drawable surfaceBeforeCard;

    private static void paintCardSurface(View area, int color) {
        if (surfaceSource != area) restoreCardSurface();
        if (surfaceSource == area) return;
        surfaceBeforeCard = area.getBackground();
        area.setBackground(new android.graphics.drawable.ColorDrawable(color));
        surfaceSource = area;
    }

    private static void restoreCardSurface() {
        if (surfaceSource != null && surfaceBeforeCard != null) {
            surfaceSource.setBackground(surfaceBeforeCard);
        }
        surfaceSource = null;
        surfaceBeforeCard = null;
    }

    /**
     * The stock keyboard draws a dark hairline along its top edge to separate itself from the app.
     * On a floating card it sits on the card's own rounded edge: invisible on the dark keyboard,
     * a black line on the light one.
     */
    private static View hairline;

    private static View[] separatorCandidates;
    private static View separatorRoot;
    private static ViewTreeObserver.OnGlobalLayoutListener separatorGuard;
    private static View separatorDecor;

    /**
     * Hooks layout instead of the draw loop: the native layout is what puts the separator back,
     * and hiding it right after layout is early enough for the frame that follows. Listening to
     * pre-draw would run a tree lookup on every frame the keyboard draws, including every
     * keystroke, for no benefit on frames where nothing moved.
     */
    private static void watchSeparators(final View decor) {
        if (separatorGuard != null && separatorDecor == decor) return;
        // The window is recreated on rotation, and a listener bound to the previous decor would
        // keep looking at a tree that is no longer on screen.
        unwatchSeparators(separatorDecor);
        separatorGuard = new ViewTreeObserver.OnGlobalLayoutListener() {
            @Override
            public void onGlobalLayout() {
                hideSeparators(decor);
            }
        };
        separatorDecor = decor;
        decor.getViewTreeObserver().addOnGlobalLayoutListener(separatorGuard);
    }

    private static void unwatchSeparators(View decor) {
        if (separatorGuard == null) return;
        if (decor != null && decor.getViewTreeObserver().isAlive()) {
            decor.getViewTreeObserver().removeOnGlobalLayoutListener(separatorGuard);
        }
        separatorGuard = null;
        separatorDecor = null;
    }

    /**
     * The stock layout shows its top separator again during its own layout passes, so hiding it
     * once per insets pass is not enough: the line is put back before the frame is drawn. The
     * candidates are collected once per keyboard area and only their visibility is touched on
     * each frame, which keeps the cost of walking the tree out of the draw path.
     */
    private static void hideSeparators(View decor) {
        View area = separatorRoot;
        if (area == null || !area.isAttachedToWindow()) {
            area = findKeyboardArea(decor);
            if (area == null) return;
            separatorRoot = area;
            separatorCandidates = collectSeparators(area);
        } else if (separatorCandidates == null) {
            separatorCandidates = collectSeparators(area);
        }
        for (View candidate : separatorCandidates) {
            if (candidate.getVisibility() != View.GONE) candidate.setVisibility(View.GONE);
        }
    }

    private static View[] collectSeparators(View area) {
        java.util.ArrayList<View> tagged = new java.util.ArrayList<>();
        collectSeparators(area, tagged, 0, true);
        if (!tagged.isEmpty()) return tagged.toArray(new View[0]);
        // Only when the layout carries no tag: the separator is 1dp tall and sits at the top of
        // its container. Narrow enough to skip the rest of the tree, broad enough to catch a
        // renamed copy.
        java.util.ArrayList<View> thin = new java.util.ArrayList<>();
        collectSeparators(area, thin, 0, false);
        return thin.toArray(new View[0]);
    }

    private static void collectSeparators(View view, java.util.List<View> out, int depth,
            boolean byTag) {
        if (view == null || depth > 10) return;
        if (view != separatorRoot) {
            if (byTag) {
                if (TOP_SEPARATOR_TAG.equals(view.getTag())) out.add(view);
            } else if (view.getTop() == 0 && view.getHeight() > 0
                    && view.getHeight() <= Math.max(1, Math.round(density(view)))
                    && view.getWidth() > 300) {
                out.add(view);
            }
        }
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            int count = Math.min(group.getChildCount(), 40);
            for (int i = 0; i < count; i++) {
                collectSeparators(group.getChildAt(i), out, depth + 1, byTag);
            }
        }
    }

    private static void hideTopHairline(View area) {
        // Re-asserted every pass: the stock code shows the line again on some of its own layout
        // updates, and hiding it once only lasted until the next one.
        if (hairline == null || !(hairline.getParent() instanceof ViewGroup)) {
            hairline = findHairline(area);
        }
        if (hairline != null && hairline.getVisibility() != View.GONE) {
            hairline.setVisibility(View.GONE);
        }
    }

    private static View findHairline(View root) {
        // The style carries this tag, so look it up directly: the geometry heuristic below can
        // settle on a different thin child of the same container, one that is already gone, and
        // leave the visible separator untouched.
        if (root != null) {
            View tagged = root.findViewWithTag(TOP_SEPARATOR_TAG);
            if (tagged != null) return tagged;
        }
        if (!(root instanceof ViewGroup)) return null;
        ViewGroup group = (ViewGroup) root;
        for (int i = 0; i < group.getChildCount(); i++) {
            View child = group.getChildAt(i);
            boolean thin = child.getId() == View.NO_ID && child.getTop() == 0
                    && child.getHeight() > 0 && child.getHeight() <= Math.ceil(density(child))
                    && child.getWidth() == group.getWidth() - group.getPaddingLeft() - group.getPaddingRight();
            if (thin) return child;
            View deeper = findHairline(child);
            if (deeper != null) return deeper;
        }
        return null;
    }

    private static void restoreTopHairline() {
        if (hairline == null) return;
        hairline.setVisibility(View.VISIBLE);
        hairline = null;
    }

    /**
     * Colour of the function layer: the row the hide-keyboard and simplified/traditional keys sit
     * on.
     *
     * <p>The handle belongs to that layer, not to the main key grid; the space key in particular is
     * painted from the keyboard palette and does not match. The keys are drawn by the keyboard
     * canvas rather than carrying a background of their own, so the colour is read back from a
     * rendered copy of the key, away from its centred glyph.
     */
    /**
     * Background of the function row, the surface the handle strip below the card continues.
     *
     * <p>The card's own background is a fixed dark drawable that the stock keyboard always covers.
     * The floating gutter leaves it showing, which reads as a dark band under a light keyboard.
     * The colour is read from the rendered card just above the gutter, at the row's left and right
     * margins where no key is drawn.
     */
    private static int functionLayerFill(View area) {
        int width = area.getWidth();
        int height = area.getHeight();
        if (width <= 8 || height <= 8) return 0;
        int y = height - Math.max(area.getPaddingBottom(), 1) - 2;
        if (y < 0 || y >= height) y = height - 2;
        try {
            android.graphics.Bitmap bitmap = android.graphics.Bitmap.createBitmap(
                    width, height, android.graphics.Bitmap.Config.ARGB_8888);
            area.draw(new android.graphics.Canvas(bitmap));
            int left = bitmap.getPixel(2, y);
            int right = bitmap.getPixel(width - 3, y);
            bitmap.recycle();
            if (android.graphics.Color.alpha(left) == 255) return left;
            if (android.graphics.Color.alpha(right) == 255) return right;
        } catch (Throwable ignored) {
            // A failed sample leaves the stock background in place.
        }
        return 0;
    }

    private static int functionLayerColor(View area) {
        // The function keys do not live under the keyboard view, and the keys themselves carry no
        // background of their own: their colour is whatever the function row paints underneath.
        // The colour is therefore read from the card's rendered pixels at the key's position.
        int[] ids = {0x7f0f0002, 0x7f0f0005, 0x7f0f004f, 0x7f0f0169,
                0x7f0f02b7, 0x7f0f0276, 0x7f0f022f};
        View root = area.getRootView();
        for (int id : ids) {
            View key = root == null ? null : root.findViewById(id);
            if (key == null || !key.isShown()) continue;
            // An empty row is the usual state of the access points bar; the next candidate still
            // describes the same layer.
            if (key.getWidth() <= 0 || key.getHeight() <= 0) continue;
            int color = functionRowInk(area, key);
            if (color != 0) return color;
        }
        return 0;
    }

    /**
     * Ink colour of the function row: the colour of the labels and arrows the hide-keyboard and
     * simplified/traditional keys are drawn with.
     *
     * <p>Their fill is a band behind the whole row and sits too close to the card to read as a
     * separate object, so the handle takes the ink instead. The row is drawn on the keyboard canvas
     * rather than by views of its own, so the colour is read back from the card's rendered pixels:
     * the band's dominant colour is its fill, and the sample furthest from it is the ink.
     */
    private static int functionRowInk(View area, View band) {
        int width = area.getWidth();
        int height = area.getHeight();
        float scale = area.getScaleX();
        if (width <= 0 || height <= 0 || scale <= 0f) return 0;
        try {
            int[] areaLocation = new int[2];
            int[] bandLocation = new int[2];
            area.getLocationOnScreen(areaLocation);
            band.getLocationOnScreen(bandLocation);
            // Window coordinates are scaled, the bitmap is not.
            int left = Math.round((bandLocation[0] - areaLocation[0]) / scale);
            int top = Math.round((bandLocation[1] - areaLocation[1]) / scale);
            int bandWidth = band.getWidth();
            int bandHeight = band.getHeight();

            android.graphics.Bitmap bitmap = android.graphics.Bitmap.createBitmap(
                    width, height, android.graphics.Bitmap.Config.ARGB_8888);
            area.draw(new android.graphics.Canvas(bitmap));
            int[] samples = new int[64];
            int count = 0;
            for (int row = 1; row <= 4 && count < samples.length; row++) {
                int y = top + bandHeight * row / 5;
                if (y < 0 || y >= height) continue;
                for (int column = 1; column <= 16 && count < samples.length; column++) {
                    int x = left + bandWidth * column / 17;
                    if (x < 0 || x >= width) continue;
                    samples[count++] = bitmap.getPixel(x, y);
                }
            }
            bitmap.recycle();
            if (count == 0) return 0;

            int fill = 0;
            int fillCount = 0;
            for (int i = 0; i < count; i++) {
                int matches = 0;
                for (int j = 0; j < count; j++) {
                    if (samples[j] == samples[i]) matches++;
                }
                if (matches > fillCount) {
                    fillCount = matches;
                    fill = samples[i];
                }
            }

            int ink = 0;
            int inkDistance = 0;
            for (int i = 0; i < count; i++) {
                int distance = distanceSquared(samples[i], fill);
                if (distance > inkDistance) {
                    inkDistance = distance;
                    ink = samples[i];
                }
            }
            // Nothing on the row stands out, so there is no ink to borrow.
            return inkDistance < 1600 ? 0 : ink;
        } catch (Throwable ignored) {
            return 0;
        }
    }

    private static int distanceSquared(int first, int second) {
        int red = android.graphics.Color.red(first) - android.graphics.Color.red(second);
        int green = android.graphics.Color.green(first) - android.graphics.Color.green(second);
        int blue = android.graphics.Color.blue(first) - android.graphics.Color.blue(second);
        return red * red + green * green + blue * blue;
    }

    /**
     * The handle goes into the window content frame: it spans the card's width, so the strip along
     * the card's bottom edge is not clipped. Elevation is raised in {@link #ensureHandle} so the
     * keyboard frame, which is a sibling covering the whole window, does not swallow the touch.
     */
    private static ViewGroup handleHost(View decor, View area) {
        View content = decor.findViewById(android.R.id.content);
        if (content instanceof ViewGroup) return (ViewGroup) content;
        return decor instanceof ViewGroup ? (ViewGroup) decor : null;
    }

    private static void removeCardShadow() {
        if (cardShadowSync != null && cardShadow != null
                && cardShadow.getParent() instanceof View) {
            ((View) cardShadow.getParent()).getViewTreeObserver()
                    .removeOnPreDrawListener(cardShadowSync);
        }
        cardShadowSync = null;
        cardShadowArea = null;
        if (cardShadow == null) return;
        ViewGroup parent = cardShadow.getParent() instanceof ViewGroup
                ? (ViewGroup) cardShadow.getParent()
                : null;
        if (parent != null) parent.removeView(cardShadow);
        cardShadow = null;
    }

    /**
     * Keeps the shadow band behind the card, at a fixed strength whatever the card's size.
     *
     * <p>The band is painted by an unscaled overlay that is told the card's current on-screen
     * rectangle. Mirroring the card's scale onto a shadow view would scale the blur with it, so the
     * shadow would look heavy on a large card and flat on a small one. A child of the card cannot be
     * used either: children take part in the card's measure pass, and since the band is sized from
     * the card, each round made both grow without bound.
     *
     * <p>The rectangle is refreshed from a pre-draw listener rather than only from the insets pass:
     * a corner drag changes the card's scale directly, without new insets, so the shadow would
     * otherwise keep a stale rectangle for the whole gesture and only adapt on release.
     */
    private static void ensureCardShadow(View area, float factor) {
        if (!(area.getParent() instanceof ViewGroup)) return;
        ViewGroup host = (ViewGroup) area.getParent();
        if (cardShadow == null || cardShadow.getParent() != host) {
            removeCardShadow();
            cardShadow = new FloatingCardShadow(area.getContext(), density(area));
            host.addView(cardShadow, 0, new FrameLayout.LayoutParams(
                    FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));
            cardShadow.setTranslationZ(-1f);
            cardShadowSync = new android.view.ViewTreeObserver.OnPreDrawListener() {
                @Override
                public boolean onPreDraw() {
                    syncCardShadow();
                    return true;
                }
            };
            host.getViewTreeObserver().addOnPreDrawListener(cardShadowSync);
        }
        // Same host can be handed a different card after a theme change or an input view rebuild.
        // Tracking only the first one would leave the shadow on stale geometry.
        cardShadowArea = area;
        syncCardShadow();
    }

    /** Places the band on the card's current rectangle. Safe to call every frame. */
    private static void syncCardShadow() {
        View area = cardShadowArea;
        if (cardShadow == null || area == null || cardShadow.getParent() == null) return;
        float scaleX = Math.abs(area.getScaleX());
        float scaleY = Math.abs(area.getScaleY());
        if (scaleX <= 0f || scaleY <= 0f) return;
        // The card's own scale, not the stored preference: during a corner drag the preference is
        // only written on release, so reading it would lag a whole gesture behind.
        float width = area.getWidth() * scaleX;
        float height = area.getHeight() * scaleY;
        if (width <= 0f || height <= 0f) return;
        int[] areaLocation = new int[2];
        area.getLocationOnScreen(areaLocation);
        int[] shadowLocation = new int[2];
        cardShadow.getLocationOnScreen(shadowLocation);
        cardShadow.setCardRect(
                areaLocation[0] - shadowLocation[0],
                areaLocation[1] - shadowLocation[1],
                width,
                height);
    }

    private static void updateHandleBounds(ViewGroup host, View area, int handleHeight) {
        if (handle == null) return;
        // Both views report in the same coordinate space, so the subtraction is meaningful. The
        // scaled extent has to be applied by hand: getWidth() stays at the pre-scale size, while
        // getLocationOnScreen() already accounts for the pivot and translation.
        int[] areaLocation = new int[2];
        area.getLocationOnScreen(areaLocation);
        int[] hostLocation = new int[2];
        host.getLocationOnScreen(hostLocation);
        float factor = appliedScale > 0f ? appliedScale : 1f;
        int cardWidth = Math.round(area.getWidth() * factor);
        int cardHeight = Math.round(area.getHeight() * factor);
        if (cardWidth <= 0 || cardHeight <= 0) return;
        int left = areaLocation[0] - hostLocation[0];
        // Inside the card's bottom edge: the gutter below the key rows is reserved for it.
        int top = areaLocation[1] - hostLocation[1] + cardHeight - handleHeight;
        FrameLayout.LayoutParams params =
                handle.getLayoutParams() instanceof FrameLayout.LayoutParams
                        ? (FrameLayout.LayoutParams) handle.getLayoutParams()
                        : new FrameLayout.LayoutParams(cardWidth, handleHeight);
        // Centre the bar in the gutter, not in the touch strip: the strip is taller than the
        // gutter and a bar centred in it would ride up onto the key rows.
        // The strip is a fixed height while the gutter inside the card is scaled, so the bar has
        // to stay clamped inside the strip. At the largest scale the raw offset put it against the
        // strip's top edge, where it was neither visible nor easy to grab; that left the card with
        // no usable way back. Keeping a margin here makes the handle reachable at every scale.
        // Half the bar plus a hair: the bar is 6 dp tall and does not scale, so clamping further
        // than that pulled the bar away from the card's bottom band at small sizes.
        float margin = 4f * density(area);
        float barCenter = area.getPaddingBottom() * factor / 2f;
        barCenter = Math.max(margin, Math.min(handleHeight - margin, barCenter));
        handle.setBarCenterFromBottom(barCenter);
        if (params.width == cardWidth && params.height == handleHeight
                && params.leftMargin == left && params.topMargin == top) {
            return;
        }
        params.width = cardWidth;
        params.height = handleHeight;
        params.gravity = android.view.Gravity.TOP | android.view.Gravity.LEFT;
        // Margins instead of translation: a laid out position keeps the view matrix identity, so
        // hit testing uses the same rectangle that is drawn.
        params.leftMargin = left;
        params.topMargin = top;
        handle.setLayoutParams(params);
    }

    private static void moveHandle(View decor, View area) {
        if (handle == null) return;
        ViewGroup host = handleHost(decor, area);
        if (host == null || handle.getParent() != host) return;
        updateHandleBounds(host, area, Math.round(HANDLE_HEIGHT_DP * density(decor)));
    }

    private static void removeHandle() {
        if (handle == null) return;
        // A queued long press would fire against a detached view.
        cancelLongPress(handle);
        ViewGroup parent = handle.getParent() instanceof ViewGroup
                ? (ViewGroup) handle.getParent()
                : null;
        if (parent != null) parent.removeView(handle);
        handle = null;
        // A fresh handle has to sample the theme again.
        handleColorSource = null;
    }

    private static final Runnable enterEditRunnable = new Runnable() {
        @Override
        public void run() {
            armingEdit = false;
            View area = idleArea;
            if (area == null) return;
            enterEditMode(area.getRootView(), area);
        }
    };

    private static void enterEditMode(View decor, View area) {
        if (editing || area == null) return;
        ViewGroup host = handleHost(decor, area);
        if (host == null) return;
        editing = true;
        dragging = false;
        scaling = false;
        armingEdit = false;
        dispatchEditMode(true);
        idleHandler.removeCallbacks(fadeOut);
        // The handle only drags; in edit mode the whole card drags, so it is not needed.
        removeHandle();
        removeEditOverlay();
        // Stock chrome: the theme supplies the dim, the border and the buttons, so they stay
        // legible on any palette. Only the geometry and the gestures belong to the card.
        // The card inflates against portrait resources so its layout never depends on the
        // orientation. That resource override also hides the theme's own drawables from the
        // stock chrome, which then falls back to flat colours: the dim turns black and the
        // translucent border reads as a different colour. The chrome has no orientation-specific
        // resources of its own, so it is inflated with the unwrapped context and keeps the theme.
        Context chromeContext = area.getContext();
        while (chromeContext instanceof android.view.ContextThemeWrapper) {
            Context base = ((android.view.ContextThemeWrapper) chromeContext).getBaseContext();
            if (base == null || base == chromeContext) break;
            chromeContext = base;
        }
        editOverlay = new FloatingKeyboardEditView(chromeContext);
        editOverlay.setLayoutParams(new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        editOverlay.setListener(new FloatingKeyboardEditView.Listener() {
            @Override
            public void onDrag(float screenX, float screenY, boolean finished) {
                handleEditDrag(screenX, screenY, finished);
            }

            @Override
            public void onScale(int corner, float screenX, float screenY, boolean finished) {
                handleEditScale(corner, screenX, screenY, finished);
            }

            @Override
            public void onReset() {
                resetFromEdit();
            }

            @Override
            public void onDone() {
                View current = idleArea;
                if (current == null) return;
                exitEditMode(current.getRootView(), current);
            }
        });
        host.addView(editOverlay);
        editOverlay.bringToFront();
        if (android.os.Build.VERSION.SDK_INT >= 21) {
            editOverlay.setElevation(Math.round(HANDLE_HEIGHT_DP * density(decor)) + 2f);
        }
        updateEditBounds(host, area);
        area.performHapticFeedback(android.view.HapticFeedbackConstants.LONG_PRESS);
        area.invalidate();
    }

    /**
     * The keyboard window went away, so edit mode has to end with it.
     *
     * <p>A theme change is reached through the theme picker, which hides the keyboard first.
     */
    public static void onKeyboardHidden() {
        detachSnapshotCover();
        snapshotBitmap = null;
        cancelGestures();
        leaveEditMode(true);
    }

    /**
     * Draws the still-attached input view right before the rebuild replaces it.
     * Only floating rebuilds need it: with the switch off the replacement docks
     * flush and no frame is caught in mid-geometry. Drawing includes the view's
     * own translation and scale, so the bitmap is what is actually on screen.
     */
    private static int snapshotLeft;
    private static int snapshotTop;

    private static void captureSnapshot(InputMethodService service) {
        // The switch has already flipped by the time the rebuild runs, so isCardEnabled
        // reflects the target mode, not what is on screen. A rebuild involves the floating
        // card whenever either the view being replaced or the mode being requested is the
        // card; without the old-view check the card-to-docked direction would never get a
        // snapshot and its mislaid first frame would show.
        boolean oldIsCard = inputViewInPortraitModeSet && inputViewInPortraitMode;
        if (service == null || (!oldIsCard && !cardEnabled)) {
            snapshotBitmap = null;
            return;
        }
        Window window = serviceWindow(service);
        View decor = window == null ? null : window.getDecorView();
        View area = decor == null ? null : findKeyboardArea(decor);
        float scaleX = area == null ? 0f : area.getScaleX();
        float scaleY = area == null ? 0f : area.getScaleY();
        if (area == null || area.getWidth() <= 0 || area.getHeight() <= 0
                || scaleX <= 0f || scaleY <= 0f) {
            snapshotBitmap = null;
            return;
        }
        // The visible rectangle, not the layout box: the card is scaled, and the cover has to
        // reproduce exactly the pixels that are on screen.
        int width = Math.round(area.getWidth() * scaleX);
        int height = Math.round(area.getHeight() * scaleY);
        if (width <= 0 || height <= 0) {
            snapshotBitmap = null;
            return;
        }
        int[] location = new int[2];
        area.getLocationOnScreen(location);
        Bitmap bitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmap);
        canvas.scale(scaleX, scaleY);
        area.draw(canvas);
        snapshotBitmap = bitmap;
        snapshotLeft = location[0];
        snapshotTop = location[1];
        snapshotPortrait = isPortrait(service);
        snapshotTakenAtMs = android.os.SystemClock.uptimeMillis();
    }

    /**
     * Rides on the new input view before it is attached. While the cover is up,
     * every frame is suppressed until the first insets pass has applied the new
     * geometry and the view has laid out, so the screen keeps showing the
     * previous frame instead of one caught mid-rebuild. Hard caps on draw count
     * and elapsed time guarantee the rebuild can never wedge the window.
     */
    /**
     * Installs the shield in the window content frame, at the rectangle the keyboard occupied
     * a moment ago, so the screen keeps showing the previous picture while the rebuilt view is
     * being attached and laid out. Inside the input view it could not work: the first frame of
     * a rebuilt view lays the keyboard area out at the top of the window, so a shield parented
     * there travels to the top with it. The handle is placed in that same frame for the same
     * kind of reason.
     *
     * <p>The shield leaves on the first frame where the keyboard area has a top offset, i.e.
     * once it sits below the window top again; caps on frames and elapsed time guarantee the
     * rebuild can never leave it behind.
     */
    /**
     * Holds the first frame of a freshly attached input view. On that frame the input method
     * window is still parked at the top of the screen with a height equal to the keyboard's,
     * so the keyboard area lays out at offset zero and would be drawn across the top of the
     * display; the window is only moved into place on the following traversal. Refusing the
     * draw keeps the previous pixels on screen instead of showing that frame. Capped so a
     * layout that never satisfies the condition cannot wedge the window.
     */
    /** Fills {@code out} with the fields whose change means the layout is mid-flight. */
    private static boolean sameStructure(int[] left, int[] right) {
        return left[0] == right[0] && left[1] == right[1]
                && left[2] == right[2] && left[3] == right[3];
    }

    private static void copyStructure(int[] from, int[] to) {
        System.arraycopy(from, 0, to, 0, 4);
    }

    private static boolean readStructure(View area, int[] out) {
        if (area == null) return false;
        int margin = -1;
        ViewGroup.LayoutParams params = area.getLayoutParams();
        if (params instanceof ViewGroup.MarginLayoutParams) {
            margin = ((ViewGroup.MarginLayoutParams) params).bottomMargin;
        }
        out[0] = area.getTop();
        out[1] = area.getHeight();
        out[2] = area.getPaddingBottom();
        out[3] = margin;
        return true;
    }

    /**
     * Keeps the keyboard from showing a layout that is halfway through a change.
     *
     * <p>Two paths reach this: a rebuilt view, whose first frame reports the height without the
     * reserved strip, and the same view restyled in place, which happens whenever the toggle
     * lands inside the rebuild debounce and no new view is created at all. Both show up as a
     * structural change (height, reserved strip, bottom margin) that a later pass completes.
     * The listener stays for the lifetime of the view so the restyle path is covered too, and
     * holds at most a couple of frames; scale and translation are ignored, so dragging and the
     * card's own motion are unaffected.
     */
    private static int guardHeld;
    private static View guardArea;
    private static final int[] guardShown = new int[4];
    private static final int[] guardPending = new int[4];
    private static final int[] guardNow = new int[4];
    private static boolean guardHasShown;
    private static boolean guardHasPending;
    private static long guardFirstAttemptAt;
    private static boolean guardFirstFrameDone;

    /**
     * Keeps the keyboard from showing a layout that is halfway through a change.
     *
     * <p>Two paths reach this: a rebuilt view, whose first frame reports the height without the
     * reserved strip, and the same view restyled in place, which happens whenever the toggle
     * lands inside the rebuild debounce and no new view is created at all. Both show up as a
     * structural change (height, reserved strip, bottom margin) that a later pass completes.
     * The listener stays for the lifetime of the view so the restyle path is covered too, and
     * holds at most a couple of frames; scale and translation are ignored, so dragging and the
     * card's own motion are unaffected.
     */
    public static void attachFirstFrameGuard(View inputView) {
        if (inputView == null) return;
        final View fresh = inputView;
        guardArea = null;
        guardHeld = 0;
        guardHasShown = false;
        guardHasPending = false;
        guardFirstAttemptAt = 0L;
        guardFirstFrameDone = false;

        final ViewTreeObserver.OnPreDrawListener guard =
                new ViewTreeObserver.OnPreDrawListener() {
                    @Override
                    public boolean onPreDraw() {
                        View area = guardArea;
                        if (area == null || !area.isAttachedToWindow()) {
                            if (keyboardAreaId == 0) {
                                keyboardAreaId = fresh.getResources().getIdentifier(
                                        "keyboard_area", "id",
                                        fresh.getContext().getPackageName());
                            }
                            area = fresh.findViewById(keyboardAreaId);
                            guardArea = area;
                        }
                        boolean readable = readStructure(area, guardNow);
                        long at = android.os.SystemClock.uptimeMillis();
                        if (guardFirstAttemptAt == 0L) guardFirstAttemptAt = at;
                        boolean passSeen = lastInsetsAppliedAtMs > guardFirstAttemptAt;
                        // A layout that repeats an impossible geometry is not settled: a window
                        // parked at the top lays the keyboard out at offset zero, and that state
                        // repeats for a frame or two before the window is moved. Stability alone
                        // therefore releases it, which is what kept showing the keyboard across
                        // the top of the display.
                        boolean placed = area != null && area.getTop() > 0
                                && area.getHeight() > 0;
                        if (!guardFirstFrameDone) {
                            if (placed && passSeen && guardHasPending
                                    && sameStructure(guardNow, guardPending)) {
                                guardFirstFrameDone = true;
                                copyStructure(guardNow, guardShown);
                                guardHasShown = readable;
                                guardHeld = 0;
                                return true;
                            }
                            copyStructure(guardNow, guardPending);
                            guardHasPending = readable;
                            guardHeld++;
                            if (guardHeld > 12) {
                                guardFirstFrameDone = true;
                                copyStructure(guardNow, guardShown);
                                guardHasShown = readable;
                                guardHeld = 0;
                                return true;
                            }
                            return false;
                        }
                        if (guardHasShown && sameStructure(guardNow, guardShown)) {
                            guardHeld = 0;
                            return true;
                        }
                        boolean stable = placed && passSeen && guardHasPending
                                && sameStructure(guardNow, guardPending);
                        copyStructure(guardNow, guardPending);
                        guardHasPending = readable;
                        guardHeld++;
                        if (stable || guardHeld > 3) {
                            copyStructure(guardNow, guardShown);
                            guardHasShown = readable;
                            guardHeld = 0;
                            return true;
                        }
                        return false;
                    }
                };

        final boolean[] registered = {false};
        final Runnable register = new Runnable() {
            @Override
            public void run() {
                if (registered[0]) return;
                ViewTreeObserver observer = fresh.getViewTreeObserver();
                if (!observer.isAlive()) return;
                observer.addOnPreDrawListener(guard);
                registered[0] = true;
            }
        };

        inputView.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
            @Override
            public void onViewAttachedToWindow(View v) {
                register.run();
            }

            @Override
            public void onViewDetachedFromWindow(View v) {
                ViewTreeObserver observer = v.getViewTreeObserver();
                if (observer.isAlive()) observer.removeOnPreDrawListener(guard);
                registered[0] = false;
            }
        });
        // The service can hand over a view that is already attached; the attach callback would
        // never arrive in that case, so register on the next loop turn regardless.
        inputView.post(register);
    }


    public static void attachSnapshotCover(View inputView) {
        detachSnapshotCover();
        Bitmap bitmap = snapshotBitmap;
        InputMethodService service = lastService == null ? null : lastService.get();
        if (bitmap == null || inputView == null || service == null) {
            snapshotBitmap = null;
            return;
        }
        long ageMs = android.os.SystemClock.uptimeMillis() - snapshotTakenAtMs;
        if (ageMs < 0L || ageMs > 800L || snapshotPortrait != isPortrait(inputView.getContext())) {
            snapshotBitmap = null;
            return;
        }
        Window window = serviceWindow(service);
        View decor = window == null ? null : window.getDecorView();
        ViewGroup host = decor == null ? null : handleHost(decor, null);
        if (host == null) {
            snapshotBitmap = null;
            return;
        }
        int[] decorLocation = new int[2];
        decor.getLocationOnScreen(decorLocation);
        final ImageView cover = new ImageView(inputView.getContext());
        cover.setImageBitmap(bitmap);
        cover.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        FrameLayout.LayoutParams params =
                new FrameLayout.LayoutParams(bitmap.getWidth(), bitmap.getHeight());
        params.leftMargin = snapshotLeft - decorLocation[0];
        params.topMargin = snapshotTop - decorLocation[1];
        host.addView(cover, params);
        cover.bringToFront();
        snapshotCover = cover;
        snapshotPreDraws = 0;
        // The removal below runs from the new view's pre-draw. A view that is replaced or taken
        // down before it ever draws would otherwise leave the shield on screen for good.
        idleHandler.postDelayed(new Runnable() {
            @Override
            public void run() {
                if (snapshotCover == cover) detachSnapshotCover();
            }
        }, 900L);
        final View fresh = inputView;
        inputView.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
            private final ViewTreeObserver.OnPreDrawListener preDraw =
                    new ViewTreeObserver.OnPreDrawListener() {
                        @Override
                        public boolean onPreDraw() {
                            if (snapshotCover == null) return true;
                            if (keyboardAreaId == 0) {
                                keyboardAreaId = fresh.getResources().getIdentifier(
                                        "keyboard_area", "id",
                                        fresh.getContext().getPackageName());
                            }
                            View area = fresh.findViewById(keyboardAreaId);
                            boolean placed = area != null && area.getTop() > 0;
                            snapshotPreDraws++;
                            long ageMs = android.os.SystemClock.uptimeMillis()
                                    - snapshotTakenAtMs;
                            if (placed || snapshotPreDraws >= 12 || ageMs > 700L) {
                                detachSnapshotCover();
                            }
                            return true;
                        }
                    };

            @Override
            public void onViewAttachedToWindow(View v) {
                v.getViewTreeObserver().addOnPreDrawListener(preDraw);
            }

            @Override
            public void onViewDetachedFromWindow(View v) {
                v.getViewTreeObserver().removeOnPreDrawListener(preDraw);
            }
        });
    }

    private static void detachSnapshotCover() {
        ImageView cover = snapshotCover;
        snapshotCover = null;
        if (cover == null) return;
        if (cover.getParent() instanceof ViewGroup) {
            ((ViewGroup) cover.getParent()).removeView(cover);
        }
        cover.setImageBitmap(null);
    }

    /**
     * The input view is being rebuilt, which is what a theme change does underneath.
     *
     * <p>Nothing survives a rebuild: the card is a new view at the docked position, so the geometry
     * taken while editing belongs to a view that no longer exists. The previous position is
     * therefore restored from preferences instead of being written from the new view.
     */
    public static void onCardRebuilt() {
        cancelGestures();
        leaveEditMode(false);
    }

    /**
     * Drops every in-flight gesture, not just edit mode.
     *
     * <p>The keyboard can go away between the long-press timer and the drag actually starting, or
     * while a corner is held. Leaving those flags set would let a queued runnable open the editor
     * on a card that is already gone, or keep {@code applyPosition} disabled for the next card.
     */
    private static void cancelGestures() {
        idleHandler.removeCallbacks(enterEditRunnable);
        armingEdit = false;
        if (handle != null) cancelLongPress(handle);
        pendingDrag = false;
        if (dragging && handle != null && handle.getParent() instanceof View) {
            // The card already sits where the finger left it; remember that spot without docking.
            View decor = (View) handle.getParent();
            View area = findKeyboardArea(decor);
            float factor = appliedScale > 0f ? appliedScale : scale(handle.getContext());
            float[] range = area == null ? null : freeRange(decor, area, factor);
            if (range != null) {
                Context context = handle.getContext();
                preferences(context).edit()
                        .putFloat(KEY_X_FRACTION + orientation(context),
                                fractionFromTranslation(area, decor, factor, range, true))
                        .putFloat(KEY_Y_FRACTION + orientation(context),
                                fractionFromTranslation(area, decor, factor, range, false))
                        .apply();
            }
        }
        dragging = false;
        scaling = false;
    }

    private static void leaveEditMode(boolean persistGeometry) {
        if (!editing) return;
        View area = idleArea;
        View decor = area != null ? area.getRootView()
                : editOverlay != null ? editOverlay.getRootView() : null;
        if (area == null && decor != null) area = findKeyboardArea(decor);
        if (area == null || decor == null) {
            editing = false;
            dispatchEditMode(false);
            removeEditOverlay();
            return;
        }
        exitEditMode(decor, area, persistGeometry);
    }

    private static void exitEditMode(View decor, View area) {
        exitEditMode(decor, area, true);
    }

    private static void exitEditMode(View decor, View area, boolean persistGeometry) {
        if (!editing) return;
        editing = false;
        dispatchEditMode(false);
        dragging = false;
        scaling = false;
        float factor = appliedScale > 0f ? appliedScale : scale(area.getContext());
        float[] range = freeRange(decor, area, factor);
        if (persistGeometry && range != null) {
            Context context = area.getContext();
            float fractionX = fractionFromTranslation(area, decor, factor, range, true);
            float fractionY = fractionFromTranslation(area, decor, factor, range, false);
            preferences(context).edit()
                    .putFloat(KEY_SCALE, factor)
                    .putFloat(KEY_X_FRACTION + orientation(context), fractionX)
                    .putFloat(KEY_Y_FRACTION + orientation(context), fractionY)
                    .apply();
        }
        removeEditOverlay();
        applyPosition(decor, area, factor);
        ensureHandle(decor, area, factor);
        scheduleIdleFade(area);
        decor.requestLayout();
    }

    private static void resetFromEdit() {
        View area = idleArea;
        if (area == null) return;
        View decor = area.getRootView();
        Context context = area.getContext();
        // Only the size is reset. The card stays where the user put it, now and after leaving edit
        // mode, so the stored position is re-derived from the current translation at the new scale
        // rather than replaced with the default.
        appliedScale = DEFAULT_SCALE;
        area.setScaleX(DEFAULT_SCALE);
        area.setScaleY(DEFAULT_SCALE);
        float[] range = freeRange(decor, area, DEFAULT_SCALE);
        android.content.SharedPreferences.Editor editor = preferences(context).edit()
                .putFloat(KEY_SCALE, DEFAULT_SCALE);
        if (range != null) {
            editor.putFloat(KEY_X_FRACTION + orientation(context),
                    fractionFromTranslation(area, decor, DEFAULT_SCALE, range, true));
            editor.putFloat(KEY_Y_FRACTION + orientation(context),
                    fractionFromTranslation(area, decor, DEFAULT_SCALE, range, false));
        }
        editor.apply();
        if (editOverlay != null && editOverlay.getParent() instanceof ViewGroup) {
            updateEditBounds((ViewGroup) editOverlay.getParent(), area);
        }
        decor.requestLayout();
    }

    private static void updateEditBounds(ViewGroup host, View area) {
        if (editOverlay == null) return;
        int[] areaLocation = new int[2];
        area.getLocationOnScreen(areaLocation);
        int[] hostLocation = new int[2];
        host.getLocationOnScreen(hostLocation);
        float factor = appliedScale > 0f ? appliedScale : 1f;
        int width = Math.round(area.getWidth() * factor);
        int height = Math.round(area.getHeight() * factor);
        if (width <= 0 || height <= 0) return;
        int left = areaLocation[0] - hostLocation[0];
        int top = areaLocation[1] - hostLocation[1];
        FrameLayout.LayoutParams params =
                editOverlay.getLayoutParams() instanceof FrameLayout.LayoutParams
                        ? (FrameLayout.LayoutParams) editOverlay.getLayoutParams()
                        : new FrameLayout.LayoutParams(width, height);
        // The dim covers only the card, not the app behind it: the overlay itself is laid out on
        // the card, and the stock layout's border frame fills it.
        if (params.width == width && params.height == height
                && params.leftMargin == left && params.topMargin == top) {
            return;
        }
        params.width = width;
        params.height = height;
        params.gravity = android.view.Gravity.TOP | android.view.Gravity.LEFT;
        params.leftMargin = left;
        params.topMargin = top;
        editOverlay.setLayoutParams(params);
        editOverlay.fitFrame();
    }

    private static void removeEditOverlay() {
        if (editOverlay == null) return;
        ViewGroup parent = editOverlay.getParent() instanceof ViewGroup
                ? (ViewGroup) editOverlay.getParent()
                : null;
        if (parent != null) parent.removeView(editOverlay);
        editOverlay = null;
    }

    /** Dragging in edit mode: any press that misses a corner or a disc moves the card. */
    private static void handleEditDrag(float screenX, float screenY, boolean finished) {
        View area = idleArea;
        if (area == null) return;
        View decor = area.getRootView();
        float factor = appliedScale > 0f ? appliedScale : 1f;
        float[] range = freeRange(decor, area, factor);
        if (range == null) return;

        if (!dragging) {
            dragDownRawX = screenX;
            dragDownRawY = screenY;
            dragStartX = fractionFromTranslation(area, decor, factor, range, true);
            dragStartY = fractionFromTranslation(area, decor, factor, range, false);
            dragging = true;
            if (finished) {
                dragging = false;
                return;
            }
        }

        float fractionX = clamp01(dragStartX + (screenX - dragDownRawX) / range[0]);
        float fractionY = clamp01(dragStartY + (screenY - dragDownRawY) / range[1]);
        area.setTranslationX(fractionX * range[0] - horizontalAnchor(decor, area, factor));
        area.setTranslationY((fractionY - 1f) * range[1] + verticalAnchor(decor));
        if (editOverlay != null && editOverlay.getParent() instanceof ViewGroup) {
            updateEditBounds((ViewGroup) editOverlay.getParent(), area);
        }
        if (finished) {
            dragging = false;
            Context context = area.getContext();
            preferences(context).edit()
                    .putFloat(KEY_X_FRACTION + orientation(context), fractionX)
                    .putFloat(KEY_Y_FRACTION + orientation(context), fractionY)
                    .apply();
        }
        decor.requestLayout();
    }

    /** Resizing in edit mode: same maths as the handle version, anchored at the opposite corner. */
    private static void handleEditScale(
            int corner, float screenX, float screenY, boolean finished) {
        View area = idleArea;
        if (area == null) return;
        View decor = area.getRootView();

        if (!scaling) {
            int width = area.getWidth();
            int height = area.getHeight();
            if (width <= 0 || height <= 0) return;
            float factor = appliedScale > 0f ? appliedScale : 1f;
            int[] location = new int[2];
            area.getLocationOnScreen(location);
            float left = location[0];
            float top = location[1];
            float right = left + width * factor;
            float bottom = top + height * factor;
            switch (corner) {
                case 0:
                    scaleAnchorX = right;
                    scaleAnchorY = bottom;
                    scaleAnchorOffX = width;
                    scaleAnchorOffY = height;
                    break;
                case 1:
                    scaleAnchorX = left;
                    scaleAnchorY = bottom;
                    scaleAnchorOffX = 0f;
                    scaleAnchorOffY = height;
                    break;
                case 2:
                    scaleAnchorX = left;
                    scaleAnchorY = top;
                    scaleAnchorOffX = 0f;
                    scaleAnchorOffY = 0f;
                    break;
                default:
                    scaleAnchorX = right;
                    scaleAnchorY = top;
                    scaleAnchorOffX = width;
                    scaleAnchorOffY = 0f;
                    break;
            }
            scaleStartDistance = distance(screenX, screenY, scaleAnchorX, scaleAnchorY);
            if (scaleStartDistance < 1f) return;
            scaleStartFactor = factor;
            scaleStartTx = area.getTranslationX();
            scaleStartTy = area.getTranslationY();
            scaling = true;
            if (finished) {
                scaling = false;
                return;
            }
        }

        if (finished) {
            scaling = false;
            float factor = appliedScale > 0f ? appliedScale : 1f;
            Context context = area.getContext();
            preferences(context).edit().putFloat(KEY_SCALE, factor).apply();
            if (editOverlay != null && editOverlay.getParent() instanceof ViewGroup) {
                updateEditBounds((ViewGroup) editOverlay.getParent(), area);
            }
            return;
        }

        float moved = distance(screenX, screenY, scaleAnchorX, scaleAnchorY);
        float factor = Math.max(MIN_SCALE,
                Math.min(MAX_SCALE, scaleStartFactor * moved / scaleStartDistance));
        // The anchored corner stays put, so growth is bounded by the room left towards the
        // dragged corner. Both the anchor and the decor bounds have to be in the same space:
        // getLocationOnScreen includes the status-bar offset, decor.getHeight does not.
        int[] decorLocation = new int[2];
        decor.getLocationOnScreen(decorLocation);
        float roomX = (corner == 1 || corner == 2)
                ? decorLocation[0] + decor.getWidth() - scaleAnchorX
                : scaleAnchorX - decorLocation[0];
        float roomY = (corner == 2 || corner == 3)
                ? decorLocation[1] + decor.getHeight() - scaleAnchorY
                : scaleAnchorY - decorLocation[1];
        if (roomX > 0f && roomY > 0f) {
            float limit = Math.min(roomX / area.getWidth(), roomY / area.getHeight());
            // The room wins over the minimum scale: clamping back up to MIN_SCALE here would let
            // the card grow past the screen edge it just ran into.
            factor = Math.min(factor, limit);
        }
        float pivotX = area.getWidth() / 2f;
        float pivotY = area.getHeight();
        float shift = scaleStartFactor - factor;
        area.setScaleX(factor);
        area.setScaleY(factor);
        appliedScale = factor;
        area.setTranslationX(scaleStartTx + (scaleAnchorOffX - pivotX) * shift);
        area.setTranslationY(scaleStartTy + (scaleAnchorOffY - pivotY) * shift);
        if (editOverlay != null && editOverlay.getParent() instanceof ViewGroup) {
            updateEditBounds((ViewGroup) editOverlay.getParent(), area);
        }
        decor.requestLayout();
    }

    private static float distance(float x1, float y1, float x2, float y2) {
        float dx = x1 - x2;
        float dy = y1 - y2;
        return (float) Math.sqrt(dx * dx + dy * dy);
    }

    /**
     * Fills {@code out} with the card in <em>screen</em> coordinates.
     *
     * <p>Deliberately not {@code getGlobalVisibleRect}: inside the IME window it reports the
     * content frame's coordinates, which sit below the window origin by the inset height.
     *
     * <p>Screen coordinates on purpose. {@code applyInsets} already moves the rectangle into window
     * space with a single {@code offset}; subtracting the window origin here as well cancelled it
     * twice and pushed the whole region above the card, so every touch below the first key row was
     * dropped.
     */
    private static boolean visualRegion(View area, Rect out) {
        if (area.getWidth() <= 0 || area.getHeight() <= 0) return false;
        int[] areaLocation = new int[2];
        area.getLocationOnScreen(areaLocation);
        float factor = appliedScale > 0f ? appliedScale : 1f;
        int width = Math.round(area.getWidth() * factor);
        int height = Math.round(area.getHeight() * factor);
        out.set(areaLocation[0], areaLocation[1],
                areaLocation[0] + width, areaLocation[1] + height);
        return !out.isEmpty();
    }

    /** Returns true when the drag subsystem consumed the event. */
    private static int touchSlop(View view) {
        if (touchSlop < 0) {
            touchSlop = android.view.ViewConfiguration.get(view.getContext()).getScaledTouchSlop();
        }
        return touchSlop;
    }

    private static void cancelLongPress(View view) {
        if (pendingLongPress != null) {
            view.removeCallbacks(pendingLongPress);
            pendingLongPress = null;
        }
        pendingDrag = false;
    }

    /**
     * Arms the long press. Moving further than the touch slop first cancels it, so a flick over the
     * handle does not drag the keyboard by accident.
     */
    /**
     * Starts a drag from the current down point.
     *
     * <p>Both entry points use it: the long-press timer, and a double-tap-hold that turned out to
     * be a drag. Anchoring on where the finger already is keeps the card from jumping by however
     * long the press took to be recognised.
     */
    private static boolean beginDrag(View view, View decor, View area) {
        float factor = appliedScale > 0f ? appliedScale : scale(view.getContext());
        float[] range = freeRange(decor, area, factor);
        if (range == null) return false;
        dragging = true;
        dragDownRawX = downRawX;
        dragDownRawY = downRawY;
        dragStartX = fractionFromTranslation(area, decor, factor, range, true);
        dragStartY = fractionFromTranslation(area, decor, factor, range, false);
        return true;
    }

    private static void armLongPress(final View view, final View decor, final View area) {
        cancelLongPress(view);
        pendingDrag = true;
        pendingLongPress = new Runnable() {
            @Override
            public void run() {
                pendingLongPress = null;
                if (!pendingDrag || !isEnabled(view.getContext())) return;
                pendingDrag = false;
                if (!beginDrag(view, decor, area)) return;
                view.performHapticFeedback(android.view.HapticFeedbackConstants.LONG_PRESS);
                wakeIdle();
            }
        };
        view.postDelayed(pendingLongPress, DRAG_LONG_PRESS_MS);
    }

    public static boolean onHandleTouch(View view, MotionEvent event) {
        if (!(view.getParent() instanceof View)) return false;
        View decor = (View) view.getParent();
        switch (event.getActionMasked()) {
            case MotionEvent.ACTION_DOWN: {
                View area = findKeyboardArea(decor);
                if (area == null) return false;
                float factor = appliedScale > 0f ? appliedScale : scale(view.getContext());
                float[] range = freeRange(decor, area, factor);
                if (range == null) return false;
                downRawX = event.getRawX();
                downRawY = event.getRawY();
                wakeIdle();
                long now = android.os.SystemClock.uptimeMillis();
                if (now - lastHandleUp <= DOUBLE_TAP_MS) {
                    // Second tap: holding it opens edit mode. Dragging is not armed this time.
                    armingEdit = true;
                    idleHandler.postDelayed(enterEditRunnable, EDIT_HOLD_MS);
                } else {
                    armingEdit = false;
                    armLongPress(view, decor, area);
                }
                return true;
            }
            case MotionEvent.ACTION_MOVE: {
                if (armingEdit) {
                    float dx = event.getRawX() - downRawX;
                    float dy = event.getRawY() - downRawY;
                    int slop = touchSlop(view);
                    if (dx * dx + dy * dy > (float) slop * slop) {
                        // Moving during the hold means this was not a double-tap-hold: drop the
                        // editor, but leave the drag to a fresh long press. Turning it into a drag
                        // here would take the hold-to-edit gesture away.
                        armingEdit = false;
                        idleHandler.removeCallbacks(enterEditRunnable);
                    }
                    return true;
                }
                if (!dragging) {
                    if (pendingDrag) {
                        float dx = event.getRawX() - downRawX;
                        float dy = event.getRawY() - downRawY;
                        int slop = touchSlop(view);
                        if (dx * dx + dy * dy > (float) slop * slop) cancelLongPress(view);
                    }
                    return true;
                }
                View area = findKeyboardArea(decor);
                float factor = appliedScale > 0f ? appliedScale : scale(view.getContext());
                float[] range = area == null ? null : freeRange(decor, area, factor);
                // Never give the gesture up here. Returning false stops this view from receiving
                // the rest of the stream, so a single frame where the card is mid-rebuild (zero
                // width) would freeze the drag with the finger still down and no way to resume.
                if (range == null) return true;
                float fractionX = clamp01(
                        dragStartX + (event.getRawX() - dragDownRawX) / range[0]);
                float fractionY = clamp01(
                        dragStartY + (event.getRawY() - dragDownRawY) / range[1]);
                area.setTranslationX(fractionX * range[0] - horizontalAnchor(decor, area, factor));
                area.setTranslationY((fractionY - 1f) * range[1] + verticalAnchor(decor));
                moveHandle(decor, area);
                return true;
            }
            // A cancelled gesture is not a release: the system took the stream away, so the card
            // must not dock, and a cancelled touch must not count as the first tap of a
            // double-tap either, or the next press would wrongly open the editor.
            case MotionEvent.ACTION_CANCEL: {
                boolean wasArmed = armingEdit;
                boolean wasDragging = dragging;
                armingEdit = false;
                dragging = false;
                pendingDrag = false;
                idleHandler.removeCallbacks(enterEditRunnable);
                cancelLongPress(view);
                // The card stays exactly where the finger left it, without the docking rule.
                if (wasDragging) persistPosition(view, decor);
                if (wasArmed || wasDragging) {
                    View current = findKeyboardArea(decor);
                    if (current != null) scheduleIdleFade(current);
                }
                return true;
            }
            case MotionEvent.ACTION_UP: {
                if (armingEdit) {
                    armingEdit = false;
                    idleHandler.removeCallbacks(enterEditRunnable);
                    return true;
                }
                cancelLongPress(view);
                if (!dragging) {
                    // A plain click, not the end of a drag, is the only thing that arms the
                    // double-tap: timing a drag would make the next press open the editor.
                    lastHandleUp = android.os.SystemClock.uptimeMillis();
                    return true;
                }
                dragging = false;
                settle(view, decor);
                View settledArea = findKeyboardArea(decor);
                if (settledArea != null) scheduleIdleFade(settledArea);
                return true;
            }
            default:
                return false;
        }
    }

    /** Stores the card's current spot without applying the docking rule. */
    private static void persistPosition(View view, View decor) {
        View area = findKeyboardArea(decor);
        if (area == null) return;
        float factor = appliedScale > 0f ? appliedScale : scale(view.getContext());
        float[] range = freeRange(decor, area, factor);
        if (range == null) return;
        Context context = view.getContext();
        preferences(context).edit()
                .putFloat(KEY_X_FRACTION + orientation(context),
                        fractionFromTranslation(area, decor, factor, range, true))
                .putFloat(KEY_Y_FRACTION + orientation(context),
                        fractionFromTranslation(area, decor, factor, range, false))
                .apply();
        // A cancelled drag leaves the card where the finger was, but the touchable region is
        // recomputed from the view tree. Without this the keys stay hittable at the old spot.
        moveHandle(decor, area);
        decor.requestLayout();
    }

    private static void settle(View view, View decor) {
        View area = findKeyboardArea(decor);
        if (area == null) return;
        float factor = appliedScale > 0f ? appliedScale : scale(view.getContext());
        float[] range = freeRange(decor, area, factor);
        if (range == null) return;
        float fractionX = fractionFromTranslation(area, decor, factor, range, true);
        float fractionY = fractionFromTranslation(area, decor, factor, range, false);
        // Docking only applies when the card is brought back down from higher up. The card rests
        // at the bottom by default, so testing the released position alone would turn every
        // horizontal drag into a dock and make it impossible to move sideways.
        // Free placement: the card stays exactly where it was released. No left/centre/right
        // snapping, which used to yank the card sideways when the finger stopped near an edge.
        if (fractionY > DOCK_THRESHOLD && dragStartY < DOCK_THRESHOLD) {
            fractionY = 1f;
            fractionX = 0.5f;
        }
        Context context = view.getContext();
        preferences(context).edit()
                .putFloat(KEY_X_FRACTION + orientation(context), fractionX)
                .putFloat(KEY_Y_FRACTION + orientation(context), fractionY)
                .apply();
        applyPosition(decor, area, factor);
        ensureHandle(decor, area, factor);
        // The touchable region is recomputed from the view tree, so this asks the window to
        // recalculate it with the card at its new place.
        decor.requestLayout();
    }

    private static float fractionFromTranslation(
            View area, View decor, float factor, float[] range, boolean horizontal) {
        if (horizontal) {
            return clamp01((area.getTranslationX() + horizontalAnchor(decor, area, factor))
                    / range[0]);
        }
        return clamp01((area.getTranslationY() - verticalAnchor(decor)) / range[1] + 1f);
    }

    private static float xFraction(Context context) {
        return preferences(context)
                .getFloat(KEY_X_FRACTION + orientation(context), DEFAULT_X_FRACTION);
    }

    private static float yFraction(Context context) {
        return preferences(context)
                .getFloat(KEY_Y_FRACTION + orientation(context), DEFAULT_Y_FRACTION);
    }

    /**
     * Key suffix for the stored placement. Read from the display, not from a Configuration:
     * the service hands out portrait resources while the card is on, so the configuration would
     * file every landscape position under the portrait key and the two orientations would
     * overwrite each other's placement.
     */
    private static String orientation(Context context) {
        return isPortrait(context) ? "portrait" : "landscape";
    }

    private static float clamp01(float value) {
        return Math.max(0f, Math.min(1f, value));
    }

    private static float density(View view) {
        return view.getResources().getDisplayMetrics().density;
    }

    private static Window serviceWindow(InputMethodService service) {
        android.app.Dialog dialog = service.getWindow();
        return dialog == null ? null : dialog.getWindow();
    }

    private static int keyboardAreaId;

    private static View findKeyboardArea(View decor) {
        // Resolved once: this runs several times per insets pass, and a resource id is fixed for
        // the life of the process.
        if (keyboardAreaId == 0) {
            String packageName = decor.getContext().getPackageName();
            keyboardAreaId = decor.getResources().getIdentifier("keyboard_area", "id", packageName);
            if (keyboardAreaId == 0) {
                Log.w(TAG, "id keyboard_area not found in " + packageName);
                return null;
            }
        }
        return decor.findViewById(keyboardAreaId);
    }
}
