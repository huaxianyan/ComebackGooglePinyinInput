package com.google.android.inputmethod.pinyin;

import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.DisplayMetrics;
import android.util.Log;
import android.util.Size;
import android.view.ContextThemeWrapper;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import android.view.inputmethod.InlineSuggestion;
import android.view.inputmethod.InlineSuggestionsRequest;
import android.view.inputmethod.InlineSuggestionsResponse;
import android.widget.inline.InlineContentView;
import android.widget.inline.InlinePresentationSpec;

import com.google.android.apps.inputmethod.libs.framework.keyboard.IKeyboardTheme;
import com.google.android.inputmethod.pinyin.headerplatform.HeaderModule;
import com.google.android.inputmethod.pinyin.headerplatform.HeaderPlatformOwner;
import com.google.android.inputmethod.pinyin.headerplatform.HeaderPlatformOwners;
import com.google.android.inputmethod.pinyin.headerplatform.HeaderRemoteSurfaceClipper;
import com.google.android.inputmethod.pinyin.headerplatform.InlineAutofillHeaderModule;

import androidx.autofill.inline.UiVersions;

import com.google.android.inputmethod.pinyin.headerplatform.HeaderAudit;
import androidx.autofill.inline.common.TextViewStyle;
import androidx.autofill.inline.common.ViewStyle;
import androidx.autofill.inline.v1.InlineSuggestionUi;

import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Executor;
import java.util.function.Consumer;

/** API 30+ bridge and lifecycle controller for Android's standard Inline Autofill protocol. */
public final class InlineAutofillCompat {
    private static final String DIAGNOSTIC_TAG = "HeaderPlatformAudit";

    /** The one switch for a capability stock 4.5.2 never had. Defaults to on. */
    private static final String PREFERENCE_KEY = "enable_inline_autofill";
    private static final int API_R = 30;
    private static final int HEADER_HEIGHT_RES_ID = 0x7f0d00a9;
    private static final int RAIL_WIDTH_RES_ID = 0x7f0d0206;
    private static final int ATTR_COLOR_LABEL_CANDIDATE = 0x7f010066;
    private static final int LAYOUT_SOFTKEY_CANDIDATE = 0x7f040171;
    private static final int ID_CANDIDATE_LABEL = 0x7f0f0183;
    /** Type size relative to the chip height, matching the platform default at full size. */
    private static final float TITLE_HEIGHT_RATIO = 0.34f;

    private static final int PRESENTATION_SPEC_COUNT = 6;
    private static final int MAX_SUGGESTION_COUNT = 6;
    private static final float FALLBACK_MAX_CHIP_WIDTH_DP = 320.0f;
    private static final long INFLATION_TIMEOUT_MS = 1200L;

    private static final Handler MAIN_HANDLER = new Handler(Looper.getMainLooper());
    private static final HeaderRemoteSurfaceClipper REMOTE_CLIPPER =
            new HeaderRemoteSurfaceClipper() {
                @Override
                public void applyClip(View view, android.graphics.Rect bounds) {
                    applyRemoteClip(view, bounds);
                }
            };
    private static int generation;
    private static boolean activeInputSession;
    private static int pendingCount;
    private static View[] pendingViews;
    private static boolean[] completedInflations;
    private static WeakReference<InlineAutofillHeaderModule> pendingModule;
    private static long pendingSessionToken;
    private static long pendingHeaderToken;
    private static volatile android.util.Size lastInflateSize;
    private static WeakReference<InlineAutofillHeaderModule> lastModule;
    private static final FloatingKeyboardCompat.EditModeListener EDIT_MODE_LISTENER =
            new FloatingKeyboardCompat.EditModeListener() {
                @Override
                public void onEditModeChanged(boolean editing) {
                    onEditMode(editing);
                }
            };
    private static Runnable timeout;
    private static boolean published;
    private static Integer activeRequestCandidateTextColor;

    private InlineAutofillCompat() {}

    public static synchronized void startInputSession() {
        generation++;
        activeInputSession = true;
        FloatingKeyboardCompat.setEditModeListener(EDIT_MODE_LISTENER);
        cancelPendingLocked();
        HeaderAudit.log("inline session started generation=" + generation);
    }

    private static boolean isEnabled(Context context) {
        try {
            return context.getSharedPreferences(
                    context.getPackageName() + "_preferences", Context.MODE_PRIVATE)
                    .getBoolean(PREFERENCE_KEY, true);
        } catch (Throwable unreadable) {
            // A preferences failure should not disable the capability.
            return true;
        }
    }

    public static synchronized InlineSuggestionsRequest createRequest(
            Context context, Bundle uiExtras) {
        HeaderAudit.remember(context);
        if (Build.VERSION.SDK_INT < API_R || context == null) {
            HeaderAudit.log("inline request rejected api/context");
            return null;
        }
        if (!isEnabled(context)) {
            // Returning null tells the framework this IME offers no inline suggestions, so no
            // request is sent to password managers and no Header area is reserved.
            HeaderAudit.log("inline request disabled by preference");
            return null;
        }
        generation++;
        activeInputSession = true;
        cancelPendingLocked();
        InlineAutofillHeaderModule module = findModule(context);
        HeaderAudit.log("inline request generation=" + generation
                + " specs=" + PRESENTATION_SPEC_COUNT
                + " maxSuggestions=" + MAX_SUGGESTION_COUNT
                + " module=" + (module != null)
                + " session=" + (module != null && module.isSessionAvailable())
                + " sessionToken=" + (module == null ? 0L : module.getSessionToken())
                + " header=" + (module != null && module.getHeaderToken() > 0L)
                + " headerToken=" + (module == null ? 0L : module.getHeaderToken()));
        if (module != null) module.clearRemoteViews();

        Resources resources = context.getResources();
        DisplayMetrics metrics = resources.getDisplayMetrics();
        // The card is drawn through a render transform, which never reaches a surface another
        // process renders into: the chip would arrive at full size inside a shrunken card.
        // Asking for the geometry and the type already multiplied by the scale makes the
        // provider render it at the size it will actually occupy.
        float cardScale = FloatingKeyboardCompat.currentCardScale(context);
        int height = resources.getDimensionPixelSize(HEADER_HEIGHT_RES_ID);
        int railWidth = resources.getDimensionPixelSize(RAIL_WIDTH_RES_ID);
        int fallbackMaxWidth = Math.max(
                1, Math.round(FALLBACK_MAX_CHIP_WIDTH_DP * metrics.density));
        int screenWidth = metrics.widthPixels > 0 ? metrics.widthPixels : fallbackMaxWidth;
        int unscaledSlotWidth = Math.max(1, screenWidth - (2 * railWidth));
        // Relax minSize to 0x0 so narrow pinned action icons and compact RemoteViews/Slices
        // are never rejected, and expand maxWidth to the full single-slot width between rails
        // so wide Keepass2Android chips are never dropped before dispatch.
        int minWidth = 0;
        int minHeight = 0;
        int inflateHeight = Math.max(1, Math.round(height * cardScale));
        int maxWidth = Math.max(1, Math.round(unscaledSlotWidth * cardScale));
        int maxHeight = Math.max(height, inflateHeight);
        Size minSize = new Size(minWidth, minHeight);
        Size maxSize = new Size(maxWidth, maxHeight);
        lastInflateSize = cardScale < 1f
                ? new Size(ViewGroup.LayoutParams.WRAP_CONTENT, inflateHeight)
                : new Size(ViewGroup.LayoutParams.WRAP_CONTENT,
                        ViewGroup.LayoutParams.WRAP_CONTENT);
        // A bound Header is the authoritative runtime theme source. Only
        // fall back to isolated native-shell resolution when Framework asks
        // before the new Header exists.
        Integer nativeCandidateColor = module == null
                ? null : module.getCurrentCandidateTextColor();
        if (nativeCandidateColor == null) {
            nativeCandidateColor = resolveKeyboardThemeCandidateColor(
                    context, ATTR_COLOR_LABEL_CANDIDATE);
        }
        activeRequestCandidateTextColor = nativeCandidateColor;
        HeaderAudit.log("inline request geometry orientation="
                + resources.getConfiguration().orientation
                + " night=" + (resources.getConfiguration().uiMode
                        & android.content.res.Configuration.UI_MODE_NIGHT_MASK)
                + " screen=" + screenWidth + "x" + metrics.heightPixels
                + " rail=" + railWidth
                + " specMin=" + minWidth + "x" + minHeight
                + " specMax=" + maxWidth + "x" + maxHeight
                + " inflate=" + lastInflateSize.getWidth() + "x" + lastInflateSize.getHeight()
                + " cardScale=" + cardScale);
        // Official AndroidX protocol bundle required by ExtServices to render
        // androidx.autofill.inline.v1 Slice presentations. Native chrome remains
        // platform-owned; these styles only make the remote payload renderable.
        ViewStyle chipStyle = new ViewStyle.Builder()
                .setBackgroundColor(0x00000000)
                .setPadding(0, 0, 0, 0)
                .setLayoutMargin(0, 0, 0, 0)
                .build();
        // Keep Provider/Framework typography unchanged. The foreground is an
        // advisory request style resolved from an empty native Candidate shell
        // through the same keyboard theme, bbc inflater, View style-sheet, and
        // drawable state as the real Candidate. No Provider payload is read.
        TextViewStyle.Builder titleStyleBuilder = new TextViewStyle.Builder();
        TextViewStyle.Builder subtitleStyleBuilder = new TextViewStyle.Builder();
        if (nativeCandidateColor != null) {
            int textColor = nativeCandidateColor.intValue();
            titleStyleBuilder.setTextColor(textColor);
            subtitleStyleBuilder.setTextColor(textColor);
        }
        if (cardScale < 1f) {
            // Derived from the requested height rather than a fixed size, so the type follows the
            // card and stays independent of the display density. The ratio is the one the
            // platform's own chip uses at full height.
            float textSp = inflateHeight * TITLE_HEIGHT_RATIO / metrics.density;
            titleStyleBuilder.setTextSize(textSp);
            subtitleStyleBuilder.setTextSize(textSp);
        }
        TextViewStyle titleStyle = titleStyleBuilder.build();
        TextViewStyle subtitleStyle = subtitleStyleBuilder.build();
        Bundle styles = UiVersions.newStylesBuilder()
                .addStyle(InlineSuggestionUi.newStyleBuilder()
                        .setChipStyle(chipStyle)
                        .setSingleIconChipStyle(chipStyle)
                        .setTitleStyle(titleStyle)
                        .setSubtitleStyle(subtitleStyle)
                        .build())
                .build();
        InlinePresentationSpec spec = new InlinePresentationSpec.Builder(minSize, maxSize)
                .setStyle(styles)
                .build();
        ArrayList<InlinePresentationSpec> specs =
                new ArrayList<InlinePresentationSpec>(PRESENTATION_SPEC_COUNT);
        for (int i = 0; i < PRESENTATION_SPEC_COUNT; i++) {
            specs.add(spec);
        }
        return new InlineSuggestionsRequest.Builder(specs)
                .setMaxSuggestionCount(MAX_SUGGESTION_COUNT)
                .build();
    }

    /**
     * Edit gestures only move a render transform, so nothing re-lays out and an embedded surface
     * can never follow them. Framework also inflates a suggestion exactly once, so a chip cannot
     * be resized afterwards: hide it for the gesture and let the next response carry the size the
     * card has by then.
     */
    private static void onEditMode(final boolean editing) {
        InlineAutofillHeaderModule module = lastModule == null ? null : lastModule.get();
        if (module == null) return;
        module.setRemoteHidden(editing);
        HeaderAudit.log("inline edit mode=" + editing);
    }

    public static synchronized boolean handleResponse(
            final Context context, final InlineSuggestionsResponse response) {
        if (context != null) HeaderAudit.remember(context);
        if (!activeInputSession || context == null || response == null) {
            HeaderAudit.log("inline response rejected active=" + activeInputSession
                    + " context=" + (context != null)
                    + " response=" + (response != null));
            return false;
        }

        final InlineAutofillHeaderModule module = findModule(context);
        if (module == null || !module.isSessionAvailable()) {
            HeaderAudit.log("inline response rejected module/session module="
                    + (module != null)
                    + " sessionToken=" + (module == null ? 0L : module.getSessionToken())
                    + " headerToken=" + (module == null ? 0L : module.getHeaderToken()));
            return false;
        }
        List<InlineSuggestion> suggestions = response.getInlineSuggestions();
        int rawCount = suggestions == null ? -1 : suggestions.size();
        int count = suggestions == null ? 0 : Math.min(MAX_SUGGESTION_COUNT, suggestions.size());
        if (count == 0) {
            // Framework can emit an empty companion response immediately after
            // a non-empty response for the same editor. Preserve only a
            // non-empty response whose asynchronous inflation is still in
            // flight. Once no inflation is pending, an empty response is an
            // explicit invalidation of any published remote Surfaces (for
            // example when a password vault is locked).
            HeaderAudit.log("inline empty response rawCount=" + rawCount
                    + " pending=" + (pendingViews != null)
                    + " published=" + published);
            if (pendingViews == null) {
                module.clearRemoteViews();
                published = false;
            }
            return true;
        }

        generation++;
        cancelPendingLocked();
        module.clearRemoteViews();
        final Size fallbackWrapSize = new Size(
                ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        final Size inflateSize = lastInflateSize != null
                ? lastInflateSize
                : fallbackWrapSize;
        HeaderAudit.log("inline response accepted rawCount=" + rawCount
                + " count=" + count
                + " inflate=" + inflateSize.getWidth() + "x" + inflateSize.getHeight()
                + " generation=" + generation
                + " sessionToken=" + module.getSessionToken()
                + " header=" + (module.getHeaderToken() > 0L)
                + " headerToken=" + module.getHeaderToken());
        lastModule = new WeakReference<>(module);
        final int callbackGeneration = generation;
        final WeakReference<InlineAutofillHeaderModule> moduleReference =
                new WeakReference<InlineAutofillHeaderModule>(module);
        pendingCount = count;
        pendingViews = new View[count];
        completedInflations = new boolean[count];
        pendingModule = moduleReference;
        pendingSessionToken = module.getSessionToken();
        pendingHeaderToken = module.getHeaderToken();
        published = false;
        final Executor executor = context.getMainExecutor();

        for (int i = 0; i < count; i++) {
            final int index = i;
            final InlineSuggestion suggestion = suggestions.get(i);
            final Consumer<InlineContentView> callback = new Consumer<InlineContentView>() {
                @Override
                public void accept(InlineContentView view) {
                    acceptInflated(callbackGeneration, moduleReference.get(), index, view);
                }
            };
            try {
                suggestion.inflate(
                        context,
                        inflateSize,
                        executor,
                        callback);
            } catch (IllegalArgumentException sizeMismatch) {
                HeaderAudit.log("inline inflate size mismatch index=" + index
                        + " wanted=" + inflateSize.getWidth() + "x" + inflateSize.getHeight()
                        + " message=" + sizeMismatch.getMessage()
                        + " retrying=WRAP_CONTENT");
                try {
                    suggestion.inflate(
                            context,
                            fallbackWrapSize,
                            executor,
                            callback);
                } catch (RuntimeException retryFailure) {
                    HeaderAudit.log("inline inflate retry threw index=" + index
                            + " type=" + retryFailure.getClass().getSimpleName()
                            + " message=" + retryFailure.getMessage());
                    acceptInflated(callbackGeneration, moduleReference.get(), index, null);
                }
            } catch (RuntimeException failure) {
                HeaderAudit.log("inline inflate threw index=" + index
                        + " type=" + failure.getClass().getSimpleName()
                        + " message=" + failure.getMessage()
                        + " wanted=" + inflateSize.getWidth() + "x" + inflateSize.getHeight());
                acceptInflated(callbackGeneration, moduleReference.get(), index, null);
            }
        }

        if (!published) {
            timeout = new Runnable() {
                @Override
                public void run() {
                    publishPartial(callbackGeneration, moduleReference.get());
                }
            };
            MAIN_HANDLER.postDelayed(timeout, INFLATION_TIMEOUT_MS);
        }
        return true;
    }

    private static synchronized void acceptInflated(
            int callbackGeneration, InlineAutofillHeaderModule module, int index, View view) {
        if (!isCurrentLocked(callbackGeneration, module) || published
                || index < 0 || index >= pendingViews.length || completedInflations[index]) {
            return;
        }
        completedInflations[index] = true;
        pendingViews[index] = view;
        ViewGroup.LayoutParams params = view == null ? null : view.getLayoutParams();
        HeaderAudit.log("inline inflate callback index=" + index
                + " view=" + (view != null)
                + " size=" + (view == null ? "none" : view.getWidth() + "x" + view.getHeight())
                + " measured=" + (view == null ? "none"
                        : view.getMeasuredWidth() + "x" + view.getMeasuredHeight())
                + " lp=" + (params == null ? "none" : params.width + "x" + params.height));
        pendingCount--;
        if (pendingCount == 0) publishLocked(callbackGeneration, module);
    }

    private static synchronized void publishPartial(
            int callbackGeneration, InlineAutofillHeaderModule module) {
        if (isCurrentLocked(callbackGeneration, module) && !published) {
            HeaderAudit.log("inline inflate timeout publishing partial generation="
                    + callbackGeneration + " remaining=" + pendingCount);
            publishLocked(callbackGeneration, module);
        }
    }

    private static boolean isCurrentLocked(
            int callbackGeneration, InlineAutofillHeaderModule module) {
        return callbackGeneration == generation
                && activeInputSession
                && module != null
                && module.isSessionAvailableFor(pendingSessionToken)
                && pendingModule != null
                && pendingModule.get() == module
                && pendingViews != null;
    }

    private static void publishLocked(
            int callbackGeneration, InlineAutofillHeaderModule module) {
        if (!isCurrentLocked(callbackGeneration, module) || published) {
            HeaderAudit.log("inline publish skipped stale/published");
            return;
        }
        published = true;
        if (timeout != null) {
            MAIN_HANDLER.removeCallbacks(timeout);
            timeout = null;
        }
        ArrayList<View> views = new ArrayList<View>(pendingViews.length);
        for (View view : pendingViews) if (view != null) views.add(view);
        pendingViews = null;
        completedInflations = null;
        pendingModule = null;
        pendingSessionToken = 0L;
        pendingHeaderToken = 0L;
        pendingCount = 0;
        if (views.isEmpty()) {
            HeaderAudit.log("inline publish empty");
            module.clearRemoteViews();
        } else {
            boolean accepted = module.setRemoteViews(
                    views, REMOTE_CLIPPER, activeRequestCandidateTextColor);
            HeaderAudit.log("inline publish views=" + views.size()
                    + " accepted=" + accepted + " header=" + (module.getHeaderToken() > 0L));
        }
    }

    private static void cancelPendingLocked() {
        if (timeout != null) {
            MAIN_HANDLER.removeCallbacks(timeout);
            timeout = null;
        }
        pendingCount = 0;
        pendingViews = null;
        completedInflations = null;
        pendingModule = null;
        pendingSessionToken = 0L;
        pendingHeaderToken = 0L;
        published = false;
    }

    private static InlineAutofillHeaderModule findModule(Context context) {
        HeaderPlatformOwner owner = HeaderPlatformOwners.find(context);
        if (owner == null) return null;
        HeaderModule module = owner.getHeaderPlatformController().getRegisteredModule(
                InlineAutofillHeaderModule.MODULE_ID);
        return module instanceof InlineAutofillHeaderModule
                ? (InlineAutofillHeaderModule) module : null;
    }

    public static void applyRemoteClip(View view, android.graphics.Rect clipBounds) {
        if (Build.VERSION.SDK_INT >= API_R && view != null) {
            view.setClipBounds(clipBounds);
        }
    }

    private static Integer resolveKeyboardThemeCandidateColor(
            Context context, int attribute) {
        Context themedContext = context;
        if (context instanceof PinyinIME) {
            // GoogleInputMethodService.getKeyboardTheme() is a cached field
            // refreshed later in the keyboard rebuild. PinyinIME.a() is the
            // native factory used by that refresh and resolves the newly
            // selected style-sheet immediately, before the new Header exists.
            IKeyboardTheme keyboardTheme = ((PinyinIME) context).a();
            if (keyboardTheme != null) {
                ContextThemeWrapper isolated = new ContextThemeWrapper(context, 0);
                isolated.getTheme().setTo(context.getTheme());
                keyboardTheme.applyToContext(isolated);
                themedContext = isolated;
                // Inflate an empty native Candidate shell so the diagnostic
                // observes the same bbc View style-sheet and drawable state as
                // a real Candidate without creating Candidate data or text.
                View candidate = LayoutInflater.from(isolated).inflate(
                        LAYOUT_SOFTKEY_CANDIDATE, null, false);
                View label = candidate.findViewById(ID_CANDIDATE_LABEL);
                if (label instanceof TextView) {
                    return Integer.valueOf(((TextView) label).getCurrentTextColor());
                }
            }
        }
        TypedArray values = themedContext.obtainStyledAttributes(new int[] { attribute });
        try {
            android.content.res.ColorStateList colors = values.getColorStateList(0);
            return colors == null ? null : Integer.valueOf(colors.getDefaultColor());
        } finally {
            values.recycle();
        }
    }

    public static synchronized void clear() {
        generation++;
        activeInputSession = false;
        activeRequestCandidateTextColor = null;
        cancelPendingLocked();
        HeaderAudit.log("inline session cleared generation=" + generation);
    }
}
