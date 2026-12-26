package com.google.android.inputmethod.pinyin;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.pm.ApplicationInfo;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.graphics.drawable.StateListDrawable;
import android.inputmethodservice.InputMethodService;
import android.media.AudioManager;
import android.os.Build;
import android.os.UserManager;
import android.os.Vibrator;
import android.text.InputType;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.ContextThemeWrapper;
import android.view.Gravity;
import android.view.HapticFeedbackConstants;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.google.android.apps.inputmethod.libs.framework.keyboard.IKeyboardTheme;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.regex.Pattern;

/**
 * Overlay that replaces the keyboard area with the clipboard history grid.
 *
 * <p>The panel is added as a child of {@code keyboard_area} so it inherits the card scale and
 * position transform for free, and it is built from a context themed with the current keyboard
 * theme so its surface, text and accents follow the active keyboard theme instead of the system
 * night mode. It owns no storage: {@link ClipboardHistoryCompat} does.
 */
public final class ClipboardPanelCompat {
    private static final String TAG = "ClipboardPanel";
    private static final int HEADER_TRAILING_SPACING_DP = 56;

    private static java.lang.ref.WeakReference<InputMethodService> serviceRef;
    private static View host;
    private static View panel;
    private static FrameLayout overlay;
    private static FrameLayout header;
    private static LinearLayout listContainer;
    private static ScrollView listScroll;
    private static View emptyView;
    private static boolean masked;
    private static long menuEntryId;
    private static boolean deleteMode;
    private static boolean confirmingClear;
    private static final Set<Long> selected = new HashSet<>();
    private static final Set<Long> revealed = new HashSet<>();
    private static boolean triggerInstalled;
    private static int panelWidth;
    private static int surfaceColor = 0xFF1F1F1F;
    private static Context colorContext;
    private static int cachedTextColor;
    private static View pendingMenuAnchor;
    private static ClipboardHistoryCompat.Entry pendingMenuEntry;
    private static View hiddenAutofillHost;
    private static int hiddenAutofillVisibility;
    private static View trackedArea;
    private static View.OnLayoutChangeListener areaLayoutListener;

    private ClipboardPanelCompat() {
    }

    /** Binds the service instance used to resolve the input connection and window. */
    public static void bind(Context context) {
        if (context instanceof InputMethodService) {
            serviceRef = new java.lang.ref.WeakReference<>((InputMethodService) context);
        }
        installDebugTrigger(context);
    }

    /** Debuggable builds only: lets adb open the panel without going through the bar. */
    private static void installDebugTrigger(Context context) {
        if (triggerInstalled || context == null) return;
        if ((context.getApplicationInfo().flags & ApplicationInfo.FLAG_DEBUGGABLE) == 0) return;
        BroadcastReceiver receiver = new BroadcastReceiver() {
            @Override public void onReceive(Context ignored, Intent intent) {
                toggle();
            }
        };
        IntentFilter filter = new IntentFilter(
                "com.google.android.inputmethod.pinyin.DEBUG_CLIPBOARD");
        if (Build.VERSION.SDK_INT < 33) return;
        Context app = context.getApplicationContext();
        app.registerReceiver(receiver, filter, Context.RECEIVER_EXPORTED);
        triggerInstalled = true;
        android.util.Log.i(TAG, "debug trigger installed");
    }

    public static boolean toggle() {
        if (isShowing()) {
            hide();
            return true;
        }
        return show();
    }

    public static boolean isShowing() {
        return panel != null && host != null && panel.getParent() == host
                && panel.getVisibility() == View.VISIBLE && panel.isAttachedToWindow()
                && host.isAttachedToWindow();
    }

    private static InputMethodService service() {
        return serviceRef == null ? null : serviceRef.get();
    }

    private static String text(Context context, String key) {
        Context localized = localizedContext(context);
        int id = localized.getResources().getIdentifier(key, "string",
                localized.getPackageName());
        return id != 0 ? localized.getString(id) : key;
    }

    private static String formatted(Context context, String key, int value) {
        Context localized = localizedContext(context);
        int id = localized.getResources().getIdentifier(key, "string",
                localized.getPackageName());
        return id != 0 ? localized.getString(id, value) : key;
    }

    public static void onEditorChanged(EditorInfo info) {
        if (service() == null) return;
        if (isShowing()) {
            hide();
            return;
        }
        boolean nextMasked = SensitiveClipboardCompat.isPasswordEditor(info);
        if (nextMasked != masked) {
            masked = nextMasked;
            revealed.clear();
        }
    }

    public static boolean show() {
        InputMethodService service = service();
        if (service == null) return false;
        android.app.Dialog dialog = service.getWindow();
        if (dialog == null || dialog.getWindow() == null) return false;
        View decor = dialog.getWindow().getDecorView();
        if (decor == null) return false;
        View area = findKeyboardArea(decor);
        if (area == null || !(area instanceof ViewGroup)) return false;
        InputConnection connection = service.getCurrentInputConnection();
        masked = SensitiveClipboardCompat.isPasswordEditor(service.getCurrentInputEditorInfo());
        if (connection == null && !masked) return false;
        removePanel();
        Context themed = themedContext(service);
        View holder = findKeyboardHolder(area);
        boolean constrained = holder != null && holder.getVisibility() == View.VISIBLE
                && holder.getWidth() > 0 && area.getScaleX() == 1f && area.getScaleY() == 1f;
        FrameLayout.LayoutParams panelParams;
        if (constrained) {
            panelParams = new FrameLayout.LayoutParams(holder.getWidth(), holder.getHeight());
            panelParams.leftMargin = holder.getLeft();
            panelParams.topMargin = holder.getTop();
            panelWidth = holder.getWidth();
        } else {
            panelParams = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
            panelWidth = area.getWidth() > 0 ? area.getWidth()
                    : service.getResources().getDisplayMetrics().widthPixels;
        }
        View view = buildPanel(themed, area);
        ViewGroup group = (ViewGroup) area;
        group.addView(view, panelParams);
        host = area;
        panel = view;
        trackedArea = area;
        if (areaLayoutListener == null) {
            areaLayoutListener = new View.OnLayoutChangeListener() {
                @Override public void onLayoutChange(View v, int l, int t, int r, int b,
                        int oldL, int oldT, int oldR, int oldB) {
                    applyContentBounds();
                }
            };
        }
        area.addOnLayoutChangeListener(areaLayoutListener);
        // Inline autofill chips render in their own Surface, so they float above any view added
        // here; hide their host while the panel covers the keyboard.
        hiddenAutofillHost = findAutofillHost(decor);
        if (hiddenAutofillHost != null) {
            hiddenAutofillVisibility = hiddenAutofillHost.getVisibility();
            hiddenAutofillHost.setVisibility(View.INVISIBLE);
        }
        refresh(themed);
        android.util.Log.i(TAG, "show masked=" + masked + " entries="
                + ClipboardHistoryCompat.snapshot().size()
                + " themed=" + (themed != service)
                + " text=" + Integer.toHexString(textColor(themed))
                + " surface=" + Integer.toHexString(surfaceColor));
        return true;
    }

    public static boolean hide() {
        if (!isShowing()) {
            removePanel();
            return false;
        }
        removePanel();
        return true;
    }

    /**
     * Consumes the back key while the panel is open: delete mode first, then the long-press menu,
     * then the panel itself.
     */
    public static boolean handleBack() {
        if (!isShowing()) return false;
        if (confirmingClear) {
            confirmingClear = false;
            refresh(panel.getContext());
            return true;
        }
        if (deleteMode) {
            exitDeleteMode(panel.getContext());
            return true;
        }
        if (menuEntryId != 0) {
            menuEntryId = 0;
            refresh(panel.getContext());
            return true;
        }
        hide();
        return true;
    }

    private static void removePanel() {
        if (trackedArea != null && areaLayoutListener != null) {
            trackedArea.removeOnLayoutChangeListener(areaLayoutListener);
        }
        trackedArea = null;
        if (panel != null && host != null && panel.getParent() == host) {
            ((ViewGroup) host).removeView(panel);
        }
        panel = null;
        host = null;
        overlay = null;
        header = null;
        listContainer = null;
        listScroll = null;
        emptyView = null;
        menuEntryId = 0;
        deleteMode = false;
        confirmingClear = false;
        selected.clear();
        revealed.clear();
        pendingMenuAnchor = null;
        pendingMenuEntry = null;
        if (hiddenAutofillHost != null) {
            try {
                hiddenAutofillHost.setVisibility(hiddenAutofillVisibility);
            } catch (Throwable unusable) {
                android.util.Log.w(TAG, "restore autofill host failed", unusable);
            }
            hiddenAutofillHost = null;
        }
        colorContext = null;
        cachedTextColor = 0;
    }

    /**
     * One-handed mode keeps the side rail visible and lays the keyboard content out in
     * keyboard_holder; the panel must fit that holder instead of covering the rail.
     */
    private static View findKeyboardHolder(View area) {
        if (!(area instanceof ViewGroup)) return null;
        int id = area.getResources().getIdentifier("keyboard_holder", "id",
                area.getContext().getPackageName());
        if (id != 0) {
            View found = area.findViewById(id);
            if (found != null && found.getParent() == area) return found;
        }
        ViewGroup group = (ViewGroup) area;
        for (int index = 0; index < group.getChildCount(); index++) {
            View child = group.getChildAt(index);
            if (child.getClass().getName().endsWith("KeyboardHolder")) return child;
        }
        return null;
    }

    private static void applyContentBounds() {
        if (panel == null || host == null || panel.getParent() != host) return;
        View holder = findKeyboardHolder(host);
        boolean constrained = holder != null && holder.getVisibility() == View.VISIBLE
                && holder.getWidth() > 0 && host.getScaleX() == 1f && host.getScaleY() == 1f;
        int targetLeft = constrained ? holder.getLeft() : 0;
        int targetTop = constrained ? holder.getTop() : 0;
        int targetWidth = constrained ? holder.getWidth() : ViewGroup.LayoutParams.MATCH_PARENT;
        int targetHeight = constrained ? holder.getHeight() : ViewGroup.LayoutParams.MATCH_PARENT;
        if (!(panel.getLayoutParams() instanceof FrameLayout.LayoutParams)) return;
        FrameLayout.LayoutParams current = (FrameLayout.LayoutParams) panel.getLayoutParams();
        int newWidth = constrained ? holder.getWidth() : host.getWidth();
        boolean widthChanged = newWidth > 0 && newWidth != panelWidth;
        boolean layoutChanged = current.leftMargin != targetLeft || current.topMargin != targetTop
                || current.width != targetWidth || current.height != targetHeight;
        if (!layoutChanged && !widthChanged) return;
        if (layoutChanged) {
            FrameLayout.LayoutParams params = new FrameLayout.LayoutParams(targetWidth, targetHeight);
            params.leftMargin = targetLeft;
            params.topMargin = targetTop;
            panel.setLayoutParams(params);
        }
        if (widthChanged) {
            panelWidth = newWidth;
            refresh(panel.getContext());
        }
    }

    private static View findAutofillHost(View root) {
        if (!(root instanceof ViewGroup)) return null;
        ViewGroup group = (ViewGroup) root;
        for (int index = 0; index < group.getChildCount(); index++) {
            View child = group.getChildAt(index);
            // The header platform host lives outside this compile unit; match it by type name.
            if (child.getClass().getName().endsWith("headerplatform.HeaderPlatformHostView")) {
                return child;
            }
            View nested = findAutofillHost(child);
            if (nested != null) return nested;
        }
        return null;
    }

    private static Context localizedContext(Context context) {
        if (Build.VERSION.SDK_INT < 33 || context == null) return context;
        android.app.LocaleManager manager =
                context.getSystemService(android.app.LocaleManager.class);
        if (manager == null) return context;
        android.os.LocaleList locales = manager.getApplicationLocales();
        if (locales.isEmpty()) return context;
        android.content.res.Configuration config =
                new android.content.res.Configuration(context.getResources().getConfiguration());
        config.setLocales(locales);
        return context.createConfigurationContext(config);
    }

    /**
     * Applies the active keyboard theme to an isolated context. Resolving theme attributes
     * through the service context itself returns the app theme, not the keyboard theme.
     */
    private static Context themedContext(Context context) {
        if (context instanceof PinyinIME) {
            IKeyboardTheme keyboardTheme = ((PinyinIME) context).a();
            if (keyboardTheme != null) {
                ContextThemeWrapper isolated = new ContextThemeWrapper(context, 0);
                isolated.getTheme().setTo(context.getTheme());
                keyboardTheme.applyToContext(isolated);
                return isolated;
            }
        }
        return context;
    }

    private static void refresh(Context context) {
        if (listContainer == null || header == null || emptyView == null) return;
        InputMethodService service = service();
        if (service != null) {
            boolean nextMasked = SensitiveClipboardCompat.isPasswordEditor(
                    service.getCurrentInputEditorInfo());
            if (nextMasked != masked) {
                masked = nextMasked;
                revealed.clear();
            }
        }
        confirmingClear = false;
        List<ClipboardHistoryCompat.Entry> entries = ClipboardHistoryCompat.snapshot();
        Set<Long> validIds = new HashSet<>();
        for (ClipboardHistoryCompat.Entry entry : entries) validIds.add(entry.id);
        selected.retainAll(validIds);
        revealed.retainAll(validIds);
        if (menuEntryId != 0 && !validIds.contains(menuEntryId)) {
            menuEntryId = 0;
        }
        boolean empty = entries.isEmpty();
        if (empty) {
            deleteMode = false;
            selected.clear();
            menuEntryId = 0;
        }
        final int scrollY = listScroll != null ? listScroll.getScrollY() : 0;
        rebuildHeader(context);
        if (overlay != null) overlay.removeAllViews();
        pendingMenuAnchor = null;
        pendingMenuEntry = null;
        listContainer.removeAllViews();
        if (listScroll != null) listScroll.setVisibility(empty ? View.GONE : View.VISIBLE);
        emptyView.setVisibility(empty ? View.VISIBLE : View.GONE);
        if (empty) return;
        buildSections(context, entries);
        if (listScroll != null && scrollY > 0) {
            listScroll.post(new Runnable() {
                @Override public void run() {
                    if (listScroll != null) listScroll.scrollTo(0, scrollY);
                }
            });
        }
        final View anchor = pendingMenuAnchor;
        final ClipboardHistoryCompat.Entry entry = pendingMenuEntry;
        pendingMenuAnchor = null;
        pendingMenuEntry = null;
        if (anchor != null && entry != null && !deleteMode) {
            final Context themed = context;
            anchor.post(new Runnable() {
                @Override public void run() {
                    if (isShowing()) showMenu(themed, anchor, entry);
                }
            });
        }
    }

    private static void rebuildHeader(final Context context) {
        header.removeAllViews();
        LinearLayout titleRow = new LinearLayout(context);
        titleRow.setOrientation(LinearLayout.HORIZONTAL);
        titleRow.setGravity(Gravity.CENTER_VERTICAL);
        FrameLayout.LayoutParams titleParams = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        titleParams.gravity = Gravity.START | Gravity.CENTER_VERTICAL;
        titleParams.leftMargin = dp(context, deleteMode ? 2 : 12);
        header.addView(titleRow, titleParams);

        if (deleteMode) {
            ImageButton back = iconButton(context, "ic_clipboard_panel_back",
                    textColor(context), 40, 10);
            bindClick(back, new View.OnClickListener() {
                @Override public void onClick(View view) {
                    exitDeleteMode(view.getContext());
                }
            });
            titleRow.addView(back, new LinearLayout.LayoutParams(dp(context, 40), dp(context, 40)));
            titleRow.addView(headerTitle(context,
                    formatted(context, "clipboard_panel_selected_count", selected.size())));

            LinearLayout actions = new LinearLayout(context);
            actions.setOrientation(LinearLayout.HORIZONTAL);
            actions.setGravity(Gravity.CENTER_VERTICAL);

            TextView clear = headerText(context, text(context, "clipboard_panel_clear_all"),
                    secondaryColor(context));
            bindClick(clear, new View.OnClickListener() {
                @Override public void onClick(View view) {
                    showClearConfirm(view.getContext());
                }
            });
            actions.addView(clear);

            final TextView ok = headerText(context, text(context, "clipboard_panel_done"),
                    textColor(context));
            ok.setEnabled(!selected.isEmpty());
            ok.setAlpha(selected.isEmpty() ? 0.5f : 1f);
            bindClick(ok, new View.OnClickListener() {
                @Override public void onClick(View view) {
                    if (selected.isEmpty()) return;
                    for (Long id : new ArrayList<>(selected)) ClipboardHistoryCompat.delete(id);
                    selected.clear();
                    deleteMode = false;
                    refresh(view.getContext());
                }
            });
            actions.addView(ok);

            FrameLayout.LayoutParams actionParams = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            actionParams.gravity = Gravity.END | Gravity.CENTER_VERTICAL;
            actionParams.rightMargin = dp(context, 6);
            header.addView(actions, actionParams);
            return;
        }

        ImageView brand = iconView(context, "ic_access_point_clipboard", secondaryColor(context));
        LinearLayout.LayoutParams brandParams = new LinearLayout.LayoutParams(
                dp(context, 20), dp(context, 20));
        brandParams.setMarginEnd(dp(context, 10));
        titleRow.addView(brand, brandParams);
        titleRow.addView(headerTitle(context, text(context, "clipboard_panel_title")));

        ImageButton trash = keyFeedbackButton(context, "ic_clipboard_panel_trash",
                secondaryColor(context));
        bindClick(trash, new View.OnClickListener() {
            @Override public void onClick(View view) {
                if (ClipboardHistoryCompat.snapshot().isEmpty()) return;
                deleteMode = true;
                selected.clear();
                menuEntryId = 0;
                refresh(view.getContext());
            }
        });
        FrameLayout.LayoutParams trashParams = new FrameLayout.LayoutParams(
                dp(context, 40), dp(context, 40));
        trashParams.gravity = Gravity.END | Gravity.CENTER_VERTICAL;
        trashParams.rightMargin = dp(context, 6 + HEADER_TRAILING_SPACING_DP);
        header.addView(trash, trashParams);

        ImageButton close = keyFeedbackButton(context, "ic_clipboard_panel_close",
                textColor(context));
        bindClick(close, new View.OnClickListener() {
            @Override public void onClick(View view) {
                hide();
            }
        });
        FrameLayout.LayoutParams closeParams = new FrameLayout.LayoutParams(
                dp(context, 40), dp(context, 40));
        closeParams.gravity = Gravity.END | Gravity.CENTER_VERTICAL;
        closeParams.rightMargin = dp(context, 6);
        header.addView(close, closeParams);
        alignHeaderTrailing(close, trash);
    }

    private static void bindClick(View view, View.OnClickListener listener) {
        view.setSoundEffectsEnabled(false);
        view.setHapticFeedbackEnabled(false);
        view.setOnClickListener(new FeedbackClickListener(listener));
    }

    private static void bindLongClick(View view, View.OnLongClickListener listener) {
        view.setSoundEffectsEnabled(false);
        view.setHapticFeedbackEnabled(false);
        view.setOnLongClickListener(new FeedbackLongClickListener(listener));
    }

    private static final class FeedbackClickListener implements View.OnClickListener {
        private final View.OnClickListener delegate;

        private FeedbackClickListener(View.OnClickListener delegate) {
            this.delegate = delegate;
        }

        @Override public void onClick(View view) {
            playKeyFeedback(view);
            delegate.onClick(view);
        }
    }

    private static final class FeedbackLongClickListener implements View.OnLongClickListener {
        private final View.OnLongClickListener delegate;

        private FeedbackLongClickListener(View.OnLongClickListener delegate) {
            this.delegate = delegate;
        }

        @Override public boolean onLongClick(View view) {
            playKeyFeedback(view);
            return delegate.onLongClick(view);
        }
    }

    @SuppressWarnings("deprecation")
    private static void playKeyFeedback(View view) {
        Context context = view.getContext();
        SharedPreferences prefs = null;
        if (!isUserLocked(context)) {
            prefs = context.getSharedPreferences(
                    context.getPackageName() + "_preferences", Context.MODE_PRIVATE);
        }
        if (getBoolean(prefs, "enable_sound_on_keypress", false)) {
            AudioManager audio = (AudioManager) context.getSystemService(Context.AUDIO_SERVICE);
            if (audio != null) {
                audio.playSoundEffect(AudioManager.FX_KEY_CLICK, soundVolume(context, prefs));
            }
        }
        if (!getBoolean(prefs, "enable_vibrate_on_keypress", true)) return;
        int defaultDuration = defaultVibrationDuration(context);
        int duration = vibrationDuration(context, prefs, defaultDuration);
        boolean differs = duration != defaultDuration;
        if (Build.VERSION.SDK_INT < 26 && !differs) return;
        Vibrator vibrator = (Vibrator) context.getSystemService(Context.VIBRATOR_SERVICE);
        if (vibrator == null) {
            performSystemTap(view);
            return;
        }
        if (defaultDuration == -1 && !differs) {
            performSystemTap(view);
        } else if (duration > 0) {
            vibrator.vibrate((long) duration);
        }
    }

    private static void performSystemTap(View view) {
        view.performHapticFeedback(HapticFeedbackConstants.KEYBOARD_TAP,
                HapticFeedbackConstants.FLAG_IGNORE_VIEW_SETTING);
    }

    private static boolean getBoolean(SharedPreferences prefs, String key, boolean fallback) {
        if (prefs == null) return fallback;
        try {
            return prefs.getBoolean(key, fallback);
        } catch (RuntimeException invalid) {
            return fallback;
        }
    }

    private static float soundVolume(Context context, SharedPreferences prefs) {
        float fallback = defaultSoundVolume(context);
        if (prefs == null || !prefs.contains("sound_volume")) return fallback;
        try {
            return prefs.getFloat("sound_volume", fallback);
        } catch (RuntimeException invalid) {
            return fallback;
        }
    }

    private static int vibrationDuration(Context context, SharedPreferences prefs,
            int fallback) {
        if (prefs == null || !prefs.contains("vibration_duration")) return fallback;
        try {
            String raw = prefs.getString("vibration_duration", null);
            if (raw == null) return fallback;
            int encoded = Integer.parseInt(raw.trim());
            return encoded == 0 ? 0 : encoded - 1;
        } catch (RuntimeException invalid) {
            return fallback;
        }
    }

    private static float defaultSoundVolume(Context context) {
        String raw = deviceOverride(context, "pref_def_value_sound_volume_on_keypress");
        if (raw == null) return -1f;
        try {
            return Float.parseFloat(raw.trim());
        } catch (NumberFormatException invalid) {
            return -1f;
        }
    }

    private static int defaultVibrationDuration(Context context) {
        String raw = deviceOverride(
                context, "pref_def_value_per_device_vibration_duration_on_keypress");
        if (raw == null) return -1;
        try {
            return Integer.parseInt(raw.trim());
        } catch (NumberFormatException invalid) {
            return -1;
        }
    }

    private static String deviceOverride(Context context, String arrayName) {
        Resources resources = context.getResources();
        int id = resources.getIdentifier(arrayName, "array", context.getPackageName());
        if (id == 0) return null;
        String unconditional = null;
        for (String entry : resources.getStringArray(id)) {
            int comma = entry.indexOf(',');
            if (comma < 0) continue;
            String condition = entry.substring(0, comma);
            String value = entry.substring(comma + 1);
            if (condition.isEmpty()) {
                if (unconditional == null) unconditional = value;
                continue;
            }
            if (matchesConditions(condition)) return value;
        }
        return unconditional;
    }

    private static boolean matchesConditions(String condition) {
        for (String clause : condition.split(":")) {
            int equals = clause.indexOf('=');
            if (equals < 0) return false;
            String field = clause.substring(0, equals);
            String pattern = clause.substring(equals + 1);
            String actual;
            if ("HARDWARE".equals(field)) actual = Build.HARDWARE;
            else if ("MODEL".equals(field)) actual = Build.MODEL;
            else if ("BRAND".equals(field)) actual = Build.BRAND;
            else if ("MANUFACTURER".equals(field)) actual = Build.MANUFACTURER;
            else return false;
            if (actual == null || !Pattern.matches(pattern, actual)) return false;
        }
        return true;
    }

    private static boolean isUserLocked(Context context) {
        if (Build.VERSION.SDK_INT < 24) return false;
        UserManager users = context.getSystemService(UserManager.class);
        return users != null && !users.isUserUnlocked();
    }

    /**
     * Places the close control on the same right-hand key column as the quick paste dismiss chip,
     * keeping the delete control just to its left.
     */
    private static void alignHeaderTrailing(final View close, final View trash) {
        final FrameLayout bar = header;
        if (bar == null) return;
        final Context context = close.getContext();
        final FrameLayout.LayoutParams closeParams =
                (FrameLayout.LayoutParams) close.getLayoutParams();
        final FrameLayout.LayoutParams trashParams =
                trash != null ? (FrameLayout.LayoutParams) trash.getLayoutParams() : null;
        // Align before the first draw: a posted pass would render the default END placement first.
        bar.getViewTreeObserver().addOnPreDrawListener(new ViewTreeObserver.OnPreDrawListener() {
            @Override public boolean onPreDraw() {
                ViewTreeObserver observer = bar.getViewTreeObserver();
                if (observer.isAlive()) observer.removeOnPreDrawListener(this);
                if (header != bar || close.getParent() != bar) return true;
                View reference = findRightColumnReference(bar);
                if (reference == null) return true;
                ClipboardDismissAlign.align(bar, close, reference);
                closeParams.gravity = Gravity.LEFT | Gravity.CENTER_VERTICAL;
                close.setLayoutParams(closeParams);
                if (trashParams != null && trash != null && trash.getParent() == bar) {
                    trashParams.gravity = Gravity.LEFT | Gravity.CENTER_VERTICAL;
                    trashParams.leftMargin = closeParams.leftMargin
                            - dp(context, HEADER_TRAILING_SPACING_DP);
                    trash.setLayoutParams(trashParams);
                }
                return false;
            }
        });
    }

    /** Prefers the header trailing slot where prime layouts place hide keyboard; other keys are fallbacks. */
    private static View findRightColumnReference(View root) {
        View decor = root.getRootView();
        if (decor == null) decor = root;
        String[] names = {
                "key_pos_header_voice", "softkey_hide_keyboard", "key_pos_del", "key_pos_move_cursor"
        };
        Resources resources = decor.getResources();
        String pkg = decor.getContext().getPackageName();
        for (String name : names) {
            int id = resources.getIdentifier(name, "id", pkg);
            if (id == 0) continue;
            View candidate = decor.findViewById(id);
            if (candidate != null && candidate.isShown() && candidate.getWidth() > 0) {
                return candidate;
            }
        }
        return null;
    }

    private static TextView headerTitle(Context context, String text) {
        TextView title = new TextView(context);
        title.setText(text);
        title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16);
        title.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        title.setTextColor(textColor(context));
        title.setIncludeFontPadding(false);
        title.setTranslationY(-dp(context, 0.75f));
        return title;
    }

    private static TextView headerText(Context context, String text, int color) {
        TextView button = new TextView(context);
        button.setText(text);
        button.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
        button.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        button.setTextColor(color);
        button.setPadding(dp(context, 12), dp(context, 8), dp(context, 12), dp(context, 8));
        return button;
    }

    private static View spacer(Context context) {
        return new View(context);
    }

    private static void showClearConfirm(final Context context) {
        if (overlay == null) return;
        confirmingClear = true;
        overlay.removeAllViews();
        View scrim = new View(context);
        scrim.setBackgroundColor(0x66000000);
        scrim.setClickable(true);
        bindClick(scrim, new View.OnClickListener() {
            @Override public void onClick(View view) {
                confirmingClear = false;
                refresh(view.getContext());
            }
        });
        overlay.addView(scrim, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        LinearLayout card = new LinearLayout(context);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setClickable(true);
        card.setPadding(dp(context, 20), dp(context, 18), dp(context, 20), dp(context, 12));
        GradientDrawable fill = new GradientDrawable();
        fill.setCornerRadius(dp(context, 16));
        fill.setColor(surfaceColor);
        card.setBackground(fill);
        card.setElevation(dp(context, 6));

        TextView title = new TextView(context);
        title.setText(text(context, "clipboard_panel_clear_confirm_title"));
        title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16);
        title.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        title.setTextColor(textColor(context));
        card.addView(title);

        TextView body = new TextView(context);
        body.setText(text(context, "clipboard_panel_clear_confirm_message"));
        body.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
        body.setTextColor(secondaryColor(context));
        body.setPadding(0, dp(context, 6), 0, dp(context, 8));
        card.addView(body);

        LinearLayout actions = new LinearLayout(context);
        actions.setOrientation(LinearLayout.HORIZONTAL);
        actions.setGravity(Gravity.END | Gravity.CENTER_VERTICAL);
        TextView cancel = headerText(context, text(context, "clipboard_panel_cancel"),
                secondaryColor(context));
        bindClick(cancel, new View.OnClickListener() {
            @Override public void onClick(View view) {
                confirmingClear = false;
                refresh(view.getContext());
            }
        });
        actions.addView(cancel);
        TextView confirm = headerText(context, text(context, "clipboard_panel_clear"),
                textColor(context));
        bindClick(confirm, new View.OnClickListener() {
            @Override public void onClick(View view) {
                confirmingClear = false;
                ClipboardHistoryCompat.clear();
                selected.clear();
                deleteMode = false;
                refresh(view.getContext());
            }
        });
        actions.addView(confirm);
        card.addView(actions);

        FrameLayout.LayoutParams cardParams = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT,
                Gravity.CENTER);
        cardParams.leftMargin = dp(context, 32);
        cardParams.rightMargin = dp(context, 32);
        overlay.addView(card, cardParams);
        android.util.Log.i(TAG, "clear confirm shown");
    }

    private static void exitDeleteMode(Context context) {
        deleteMode = false;
        selected.clear();
        refresh(context);
    }

    private static void buildSections(Context context, List<ClipboardHistoryCompat.Entry> entries) {
        List<ClipboardHistoryCompat.Entry> pinned = new ArrayList<>();
        List<ClipboardHistoryCompat.Entry> recent = new ArrayList<>();
        for (ClipboardHistoryCompat.Entry entry : entries) {
            if (entry.pinned) pinned.add(entry);
            else recent.add(entry);
        }
        addSection(context, text(context, "clipboard_panel_section_pinned"), pinned, true);
        addSection(context, text(context, "clipboard_panel_section_recent"), recent, false);
    }

    private static void addSection(final Context context, String label,
            List<ClipboardHistoryCompat.Entry> entries, boolean first) {
        if (entries.isEmpty()) return;
        TextView title = new TextView(context);
        title.setText(label);
        title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12);
        title.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        title.setLetterSpacing(0.02f);
        title.setTextColor(secondaryColor(context));
        LinearLayout.LayoutParams labelParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        labelParams.topMargin = first ? 0 : dp(context, 8);
        labelParams.bottomMargin = dp(context, 6);
        listContainer.addView(title, labelParams);

        int gap = dp(context, 8);
        int cardWidth = (panelWidth - dp(context, 32) - gap) / 2;
        for (int index = 0; index < entries.size(); index += 2) {
            LinearLayout row = new LinearLayout(context);
            row.setOrientation(LinearLayout.HORIZONTAL);
            View left = buildCard(context, entries.get(index));
            row.addView(left, new LinearLayout.LayoutParams(
                    0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            View right = null;
            if (index + 1 < entries.size()) {
                right = buildCard(context, entries.get(index + 1));
            }
            View gapView = new View(context);
            row.addView(gapView, new LinearLayout.LayoutParams(gap,
                    ViewGroup.LayoutParams.MATCH_PARENT));
            if (right != null) {
                row.addView(right, new LinearLayout.LayoutParams(
                        0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
                equalizeRow(left, right, cardWidth);
            } else {
                row.addView(new View(context), new LinearLayout.LayoutParams(0, 0, 1f));
            }
            LinearLayout.LayoutParams rowParams = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            rowParams.bottomMargin = gap;
            listContainer.addView(row, rowParams);
        }
    }

    /** Both cards in a row share the taller card's height so the grid stays even. */
    private static void equalizeRow(View left, View right, int cardWidth) {
        try {
            int widthSpec = View.MeasureSpec.makeMeasureSpec(
                    Math.max(1, cardWidth), View.MeasureSpec.EXACTLY);
            int heightSpec = View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED);
            left.measure(widthSpec, heightSpec);
            right.measure(widthSpec, heightSpec);
            int max = Math.max(left.getMeasuredHeight(), right.getMeasuredHeight());
            left.setMinimumHeight(max);
            right.setMinimumHeight(max);
        } catch (Throwable unusable) {
        }
    }

    private static View buildCard(final Context context, final ClipboardHistoryCompat.Entry entry) {
        final boolean isSelected = deleteMode && selected.contains(entry.id);
        final boolean highlighted = isSelected || (!deleteMode && entry.id == menuEntryId);
        FrameLayout card = new FrameLayout(context);
        GradientDrawable fill = new GradientDrawable();
        fill.setCornerRadius(dp(context, 12));
        fill.setColor(highlighted ? cardSelectedColor(context) : cardColor(context));
        if (highlighted) fill.setStroke(dp(context, 2), textColor(context));
        GradientDrawable mask = new GradientDrawable();
        mask.setCornerRadius(dp(context, 12));
        mask.setColor(0xFFFFFFFF);
        card.setBackground(new RippleDrawable(
                ColorStateList.valueOf(withAlpha(textColor(context), 0.12f)), fill, mask));

        final boolean hideText = masked || entry.sensitive;
        final boolean isRevealed = hideText && revealed.contains(entry.id);
        final boolean showEye = hideText && !deleteMode;
        TextView label = new TextView(context);
        label.setText(hideText && !isRevealed
                ? SensitiveClipboardCompat.mask(entry.text) : entry.text);
        label.setMaxLines(2);
        label.setEllipsize(TextUtils.TruncateAt.END);
        label.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
        label.setTextColor(textColor(context));
        int right = deleteMode ? 36 : (entry.pinned ? 22 : 0);
        if (showEye) right = entry.pinned ? 60 : 40;
        label.setPadding(dp(context, 12), dp(context, 10), dp(context, 12 + right), dp(context, 10));
        label.setMinHeight(dp(context, 52));
        label.setGravity(Gravity.CENTER_VERTICAL);
        card.addView(label, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        if (hideText && !isRevealed) {
            card.setContentDescription(text(context, "clipboard_panel_sensitive_content_desc"));
        }

        if (deleteMode) {
            FrameLayout box = new FrameLayout(context);
            GradientDrawable circle = new GradientDrawable();
            circle.setShape(GradientDrawable.OVAL);
            if (isSelected) {
                circle.setColor(textColor(context));
            } else {
                circle.setColor(0x00000000);
                circle.setStroke(dp(context, 1.5f), secondaryColor(context));
            }
            box.setBackground(circle);
            if (isSelected) {
                ImageView check = iconView(context, "ic_clipboard_panel_check", surfaceColor);
                FrameLayout.LayoutParams checkParams = new FrameLayout.LayoutParams(
                        dp(context, 12), dp(context, 12), Gravity.CENTER);
                box.addView(check, checkParams);
            }
            FrameLayout.LayoutParams boxParams = new FrameLayout.LayoutParams(
                    dp(context, 18), dp(context, 18), Gravity.TOP | Gravity.END);
            boxParams.topMargin = dp(context, 8);
            boxParams.rightMargin = dp(context, 8);
            card.addView(box, boxParams);
        } else if (hideText) {
            LinearLayout rightRow = new LinearLayout(context);
            rightRow.setOrientation(LinearLayout.HORIZONTAL);
            rightRow.setGravity(Gravity.CENTER_VERTICAL);
            if (entry.pinned) {
                ImageView pin = iconView(context, "ic_clipboard_panel_pin", secondaryColor(context));
                LinearLayout.LayoutParams pinParams = new LinearLayout.LayoutParams(
                        dp(context, 16), dp(context, 16));
                pinParams.setMarginEnd(dp(context, 4));
                rightRow.addView(pin, pinParams);
            }
            ImageButton eye = iconButton(context,
                    isRevealed ? "ic_clipboard_panel_eye_off" : "ic_clipboard_panel_eye",
                    secondaryColor(context), 36, 8);
            eye.setContentDescription(text(context, isRevealed
                    ? "clipboard_panel_hide_revealed" : "clipboard_panel_show_revealed"));
            bindClick(eye, new View.OnClickListener() {
                @Override public void onClick(View view) {
                    if (!revealed.remove(entry.id)) revealed.add(entry.id);
                    refresh(view.getContext());
                }
            });
            rightRow.addView(eye, new LinearLayout.LayoutParams(dp(context, 36), dp(context, 36)));
            FrameLayout.LayoutParams rowParams = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT,
                    Gravity.END | Gravity.CENTER_VERTICAL);
            rowParams.rightMargin = dp(context, 4);
            card.addView(rightRow, rowParams);
        } else if (entry.pinned) {
            ImageView pin = iconView(context, "ic_clipboard_panel_pin", secondaryColor(context));
            FrameLayout.LayoutParams pinParams = new FrameLayout.LayoutParams(
                    dp(context, 16), dp(context, 16), Gravity.TOP | Gravity.END);
            pinParams.topMargin = dp(context, 8);
            pinParams.rightMargin = dp(context, 8);
            card.addView(pin, pinParams);
        }

        bindClick(card, new View.OnClickListener() {
            @Override public void onClick(View view) {
                if (deleteMode) {
                    if (!selected.remove(entry.id)) selected.add(entry.id);
                    refresh(view.getContext());
                    return;
                }
                if (menuEntryId != 0) {
                    menuEntryId = 0;
                    refresh(view.getContext());
                    return;
                }
                commit(entry);
            }
        });
        if (!deleteMode) {
            bindLongClick(card, new View.OnLongClickListener() {
                @Override public boolean onLongClick(View view) {
                    menuEntryId = entry.id;
                    refresh(view.getContext());
                    return true;
                }
            });
        }
        if (entry.id == menuEntryId && !deleteMode) {
            pendingMenuAnchor = card;
            pendingMenuEntry = entry;
        }
        return card;
    }

    private static void commit(ClipboardHistoryCompat.Entry entry) {
        InputMethodService service = service();
        if (service == null) return;
        InputConnection connection = service.getCurrentInputConnection();
        if (connection == null) return;
        connection.commitText(entry.text, 1);
        android.util.Log.i(TAG, "commit length=" + entry.text.length());
        hide();
    }

    private static void showMenu(final Context context, View anchor,
            final ClipboardHistoryCompat.Entry entry) {
        if (overlay == null || anchor == null) return;
        LinearLayout pill = new LinearLayout(context);
        pill.setOrientation(LinearLayout.HORIZONTAL);
        pill.setGravity(Gravity.CENTER_VERTICAL);
        GradientDrawable bg = new GradientDrawable();
        bg.setCornerRadius(dp(context, 20));
        bg.setColor(blend(surfaceColor, textColor(context), 0.14f));
        pill.setBackground(bg);
        pill.setPadding(dp(context, 2), dp(context, 2), dp(context, 2), dp(context, 2));
        pill.setElevation(dp(context, 4));

        ImageButton pinButton = iconButton(context, "ic_clipboard_panel_pin",
                textColor(context), 36, 8);
        bindClick(pinButton, new View.OnClickListener() {
            @Override public void onClick(View view) {
                menuEntryId = 0;
                ClipboardHistoryCompat.togglePin(entry.id);
                refresh(view.getContext());
            }
        });
        pill.addView(pinButton, new LinearLayout.LayoutParams(dp(context, 36), dp(context, 36)));

        ImageButton trashButton = iconButton(context, "ic_clipboard_panel_trash",
                textColor(context), 36, 8);
        bindClick(trashButton, new View.OnClickListener() {
            @Override public void onClick(View view) {
                menuEntryId = 0;
                ClipboardHistoryCompat.delete(entry.id);
                refresh(view.getContext());
            }
        });
        pill.addView(trashButton, new LinearLayout.LayoutParams(dp(context, 36), dp(context, 36)));

        ImageButton closeButton = iconButton(context, "ic_clipboard_panel_close",
                textColor(context), 36, 8);
        bindClick(closeButton, new View.OnClickListener() {
            @Override public void onClick(View view) {
                menuEntryId = 0;
                refresh(view.getContext());
            }
        });
        pill.addView(closeButton, new LinearLayout.LayoutParams(dp(context, 36), dp(context, 36)));

        int[] rootLoc = new int[2];
        int[] anchorLoc = new int[2];
        overlay.getLocationInWindow(rootLoc);
        anchor.getLocationInWindow(anchorLoc);
        pill.measure(View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED),
                View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED));
        float scaleX = ClipboardDismissAlign.accumulatedScaleX(overlay);
        float scaleY = ClipboardDismissAlign.accumulatedScaleY(overlay);
        int localLeft = Math.round((anchorLoc[0] - rootLoc[0]) / scaleX);
        int localTop = Math.round((anchorLoc[1] - rootLoc[1]) / scaleY);
        int menuWidth = pill.getMeasuredWidth();
        int menuHeight = pill.getMeasuredHeight();
        int gap = dp(context, 6);
        int margin = dp(context, 8);
        int left = localLeft;
        int top = localTop + anchor.getHeight() + gap;
        int maxLeft = Math.max(margin, overlay.getWidth() - menuWidth - margin);
        if (left > maxLeft) left = maxLeft;
        if (left < margin) left = margin;
        int overlayHeight = overlay.getHeight();
        if (overlayHeight > 0 && top + menuHeight + margin > overlayHeight) {
            top = Math.max(margin, localTop - gap - menuHeight);
        }
        FrameLayout.LayoutParams params = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        params.leftMargin = left;
        params.topMargin = top;
        overlay.addView(pill, params);
    }

    private static View buildPanel(Context context, View hostArea) {
        FrameLayout root = new FrameLayout(context);
        root.setClickable(true);
        Drawable background = hostArea.getBackground();
        if (background != null && background.getConstantState() != null) {
            root.setBackground(background.getConstantState()
                    .newDrawable(context.getResources()).mutate());
        } else {
            Drawable themed = themeDrawable(context, "BgKeyboardArea");
            if (themed != null) {
                root.setBackground(themed);
            } else {
                root.setBackgroundColor(0xFF1F1F1F);
            }
        }
        surfaceColor = sampleSurface(root.getBackground(), 0xFF1F1F1F);
        bindClick(root, new View.OnClickListener() {
            @Override public void onClick(View view) {
                if (menuEntryId != 0 && !deleteMode) {
                    menuEntryId = 0;
                    refresh(view.getContext());
                }
            }
        });

        LinearLayout column = new LinearLayout(context);
        column.setOrientation(LinearLayout.VERTICAL);
        header = new FrameLayout(context);
        column.addView(header, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, headerHeight(context)));

        View rule = new View(context);
        rule.setBackgroundColor(dividerColor(context));
        LinearLayout.LayoutParams ruleParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, dp(context, 1)));
        ruleParams.leftMargin = dp(context, 16);
        ruleParams.rightMargin = dp(context, 16);
        column.addView(rule, ruleParams);

        ScrollView scroll = new ScrollView(context);
        scroll.setVerticalScrollBarEnabled(true);
        scroll.setScrollbarFadingEnabled(false);
        listScroll = scroll;
        listContainer = new LinearLayout(context);
        listContainer.setOrientation(LinearLayout.VERTICAL);
        listContainer.setPadding(dp(context, 16), dp(context, 8), dp(context, 16), dp(context, 12));
        scroll.addView(listContainer, new ScrollView.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        column.addView(scroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

        emptyView = buildEmpty(context);
        column.addView(emptyView, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

        root.addView(column, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        overlay = new FrameLayout(context);
        root.addView(overlay, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        return root;
    }

    private static View buildEmpty(Context context) {
        LinearLayout box = new LinearLayout(context);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setGravity(Gravity.CENTER_HORIZONTAL | Gravity.CENTER_VERTICAL);

        FrameLayout ring = new FrameLayout(context);
        GradientDrawable oval = new GradientDrawable();
        oval.setShape(GradientDrawable.OVAL);
        oval.setColor(cardColor(context));
        ring.setBackground(oval);
        ImageView icon = iconView(context, "ic_access_point_clipboard", secondaryColor(context));
        ring.addView(icon, new FrameLayout.LayoutParams(
                dp(context, 26), dp(context, 26), Gravity.CENTER));
        box.addView(ring, new LinearLayout.LayoutParams(dp(context, 56), dp(context, 56)));

        TextView hint = new TextView(context);
        hint.setText(text(context, "clipboard_panel_empty_hint"));
        hint.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13);
        hint.setTextColor(secondaryColor(context));
        LinearLayout.LayoutParams hintParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        hintParams.topMargin = dp(context, 12);
        box.addView(hint, hintParams);
        return box;
    }

    private static ImageView iconView(Context context, String name, int tint) {
        ImageView view = new ImageView(context);
        view.setImageResource(iconRes(context, name));
        view.setImageTintList(ColorStateList.valueOf(tint));
        view.setScaleType(ImageView.ScaleType.FIT_CENTER);
        return view;
    }

    private static ImageButton iconButton(Context context, String name, int tint,
            int sizeDp, int paddingDp) {
        ImageButton button = new ImageButton(context);
        button.setImageResource(iconRes(context, name));
        button.setImageTintList(ColorStateList.valueOf(tint));
        button.setScaleType(ImageView.ScaleType.FIT_CENTER);
        button.setPadding(dp(context, paddingDp), dp(context, paddingDp),
                dp(context, paddingDp), dp(context, paddingDp));
        TypedValue ripple = new TypedValue();
        if (context.getTheme().resolveAttribute(
                android.R.attr.selectableItemBackgroundBorderless, ripple, true)
                && ripple.resourceId != 0) {
            button.setBackgroundResource(ripple.resourceId);
        } else {
            button.setBackgroundColor(0x00000000);
        }
        return button;
    }

    private static ImageButton keyFeedbackButton(Context context, String name, int tint) {
        ImageButton button = iconButton(context, name, tint, 40, 10);
        // Native keys fill their full bounds on touch down; a borderless ripple stays small on a
        // short tap and only reaches the square while held.
        StateListDrawable feedback = new StateListDrawable();
        feedback.addState(new int[]{android.R.attr.state_pressed},
                new ColorDrawable(withAlpha(textColor(context), 0.10f)));
        feedback.addState(new int[0], new ColorDrawable(0x00000000));
        button.setBackground(feedback);
        return button;
    }

    private static int iconRes(Context context, String name) {
        return context.getResources().getIdentifier(name, "drawable", context.getPackageName());
    }

    private static int textColor(Context context) {
        if (context == colorContext && cachedTextColor != 0) return cachedTextColor;
        Integer candidate = candidateTextColor(context);
        int result;
        if (candidate != null) {
            result = candidate;
        } else {
            boolean night = (context.getResources().getConfiguration().uiMode
                    & android.content.res.Configuration.UI_MODE_NIGHT_MASK)
                    == android.content.res.Configuration.UI_MODE_NIGHT_YES;
            result = night ? 0xFFEDEDED : 0xFF1F1F1F;
        }
        colorContext = context;
        cachedTextColor = result;
        return result;
    }

    /**
     * Reads the candidate label color the keyboard theme actually resolves to. Resolving the
     * theme attribute directly is unreliable outside the header's own candidate inflation path.
     */
    private static Integer candidateTextColor(Context context) {
        int layout = context.getResources().getIdentifier("softkey_candidate", "layout",
                context.getPackageName());
        int labelId = context.getResources().getIdentifier("label", "id",
                context.getPackageName());
        if (layout == 0 || labelId == 0) return null;
        try {
            View candidate = LayoutInflater.from(context).inflate(layout, null, false);
            View label = candidate.findViewById(labelId);
            if (label instanceof TextView) return ((TextView) label).getCurrentTextColor();
        } catch (Throwable unusable) {
            return null;
        }
        return null;
    }

    private static int secondaryColor(Context context) {
        return withAlpha(textColor(context), 0.70f);
    }

    private static int dividerColor(Context context) {
        return withAlpha(textColor(context), 0.12f);
    }

    private static int cardColor(Context context) {
        return withAlpha(textColor(context), 0.10f);
    }

    private static int cardSelectedColor(Context context) {
        return withAlpha(textColor(context), 0.20f);
    }

    private static int withAlpha(int color, float alpha) {
        int a = Math.max(0, Math.min(255, Math.round(alpha * 255f)));
        return (a << 24) | (color & 0x00FFFFFF);
    }

    private static int blend(int from, int to, float ratio) {
        float keep = 1f - ratio;
        int r = Math.round(((from >> 16) & 0xFF) * keep + ((to >> 16) & 0xFF) * ratio);
        int g = Math.round(((from >> 8) & 0xFF) * keep + ((to >> 8) & 0xFF) * ratio);
        int b = Math.round((from & 0xFF) * keep + (to & 0xFF) * ratio);
        return 0xFF000000 | (r << 16) | (g << 8) | b;
    }

    private static int sampleSurface(Drawable drawable, int fallback) {
        try {
            if (drawable instanceof ColorDrawable) {
                return ((ColorDrawable) drawable).getColor();
            }
            if (drawable != null) {
                Bitmap bitmap = Bitmap.createBitmap(4, 4, Bitmap.Config.ARGB_8888);
                Canvas canvas = new Canvas(bitmap);
                drawable.setBounds(0, 0, 4, 4);
                drawable.draw(canvas);
                int pixel = bitmap.getPixel(2, 2);
                bitmap.recycle();
                return pixel;
            }
        } catch (Throwable unusable) {
        }
        return fallback;
    }

    private static Drawable themeDrawable(Context context, String name) {
        int attr = context.getResources().getIdentifier(name, "attr", context.getPackageName());
        if (attr == 0) return null;
        TypedValue value = new TypedValue();
        if (!context.getTheme().resolveAttribute(attr, value, true)) return null;
        if (value.resourceId != 0) {
            try {
                return context.getResources().getDrawable(value.resourceId, context.getTheme());
            } catch (Throwable unusable) {
                return null;
            }
        }
        return null;
    }

    private static int dp(Context context, float value) {
        return (int) (value * context.getResources().getDisplayMetrics().density + 0.5f);
    }

    private static int headerHeight(Context context) {
        int id = context.getResources().getIdentifier("keyboard_header_height", "dimen",
                context.getPackageName());
        if (id != 0) {
            int height = context.getResources().getDimensionPixelSize(id);
            if (height > 0) return height;
        }
        return dp(context, 40);
    }

    private static View findKeyboardArea(View decor) {
        int id = decor.getResources().getIdentifier("keyboard_area", "id",
                decor.getContext().getPackageName());
        return id == 0 ? null : decor.findViewById(id);
    }
}
