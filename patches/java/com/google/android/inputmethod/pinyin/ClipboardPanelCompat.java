package com.google.android.inputmethod.pinyin;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.ApplicationInfo;
import android.util.TypedValue;
import android.view.ContextThemeWrapper;
import android.graphics.drawable.Drawable;
import android.inputmethodservice.InputMethodService;
import android.os.Build;
import android.text.InputType;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.view.LayoutInflater;
import android.view.ViewGroup;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.google.android.apps.inputmethod.libs.framework.keyboard.IKeyboardTheme;

import java.util.List;

/**
 * Overlay that replaces the keyboard area with the clipboard history list.
 *
 * <p>The panel is added as a child of {@code keyboard_area} so it inherits the card scale and
 * position transform for free, and it is built from a context themed with the current keyboard
 * theme so its surface, text and accents follow the active keyboard theme instead of the system
 * night mode. It owns no storage: {@link ClipboardHistoryCompat} does.
 */
public final class ClipboardPanelCompat {
    private static final String TAG = "ClipboardPanel";

    private static InputMethodService service;
    private static View host;
    private static View panel;
    private static LinearLayout listContainer;
    private static ScrollView listScroll;
    private static TextView emptyView;
    private static boolean masked;
    private static long menuEntryId;
    private static boolean triggerInstalled;

    private ClipboardPanelCompat() {
    }

    /** Binds the service instance used to resolve the input connection and window. */
    public static void bind(Context context) {
        if (context instanceof InputMethodService) service = (InputMethodService) context;
        installDebugTrigger(context);
    }

    /** Debuggable builds only: lets adb open the panel without going through the bar. */
    private static void installDebugTrigger(Context context) {
        if (triggerInstalled || context == null) return;
        if ((context.getApplicationInfo().flags & ApplicationInfo.FLAG_DEBUGGABLE) == 0) return;
        triggerInstalled = true;
        BroadcastReceiver receiver = new BroadcastReceiver() {
            @Override public void onReceive(Context ignored, Intent intent) {
                toggle();
            }
        };
        IntentFilter filter = new IntentFilter(
                "com.google.android.inputmethod.pinyin.DEBUG_CLIPBOARD");
        Context app = context.getApplicationContext();
        if (Build.VERSION.SDK_INT >= 33) {
            app.registerReceiver(receiver, filter, Context.RECEIVER_EXPORTED);
        } else {
            app.registerReceiver(receiver, filter);
        }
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
                && panel.getVisibility() == View.VISIBLE;
    }

    public static boolean show() {
        if (service == null) return false;
        android.app.Dialog dialog = service.getWindow();
        if (dialog == null || dialog.getWindow() == null) return false;
        View decor = dialog.getWindow().getDecorView();
        if (decor == null) return false;
        View area = findKeyboardArea(decor);
        if (area == null || !(area instanceof ViewGroup)) return false;
        InputConnection connection = service.getCurrentInputConnection();
        masked = isPasswordEditor(service.getCurrentInputEditorInfo());
        if (connection == null && !masked) return false;
        removePanel();
        Context themed = themedContext(service);
        View view = buildPanel(themed, area);
        ViewGroup group = (ViewGroup) area;
        group.addView(view, new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        host = area;
        panel = view;
        refresh(themed);
        android.util.Log.i(TAG, "show masked=" + masked + " entries="
                + ClipboardHistoryCompat.snapshot().size()
                + " themed=" + (themed != service)
                + " text=" + Integer.toHexString(textColor(themed)));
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

    private static void removePanel() {
        if (panel != null && host != null && panel.getParent() == host) {
            ((ViewGroup) host).removeView(panel);
        }
        panel = null;
        host = null;
        listContainer = null;
        listScroll = null;
        emptyView = null;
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
        if (listContainer == null || emptyView == null) return;
        listContainer.removeAllViews();
        List<ClipboardHistoryCompat.Entry> entries = ClipboardHistoryCompat.snapshot();
        boolean empty = entries.isEmpty();
        if (listScroll != null) listScroll.setVisibility(empty ? View.GONE : View.VISIBLE);
        emptyView.setVisibility(empty ? View.VISIBLE : View.GONE);
        for (int index = 0; index < entries.size(); index++) {
            final ClipboardHistoryCompat.Entry entry = entries.get(index);
            listContainer.addView(buildRow(context, entry), new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            if (entry.id == menuEntryId) {
                listContainer.addView(buildActions(context, entry), new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            }
            if (index < entries.size() - 1) {
                View line = new View(context);
                line.setBackgroundColor(separatorColor(context));
                listContainer.addView(line, new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, dp(context, 1))));
            }
        }
    }

    private static View buildRow(final Context context, final ClipboardHistoryCompat.Entry entry) {
        LinearLayout row = new LinearLayout(context);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(context, 16), dp(context, 12), dp(context, 16), dp(context, 12));
        TypedValue ripple = new TypedValue();
        if (context.getTheme().resolveAttribute(
                android.R.attr.selectableItemBackground, ripple, true) && ripple.resourceId != 0) {
            row.setBackgroundResource(ripple.resourceId);
        }
        TextView label = new TextView(context);
        label.setText(masked ? mask(entry.text) : entry.text);
        label.setMaxLines(2);
        label.setEllipsize(TextUtils.TruncateAt.END);
        label.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16);
        label.setTextColor(textColor(context));
        row.addView(label, new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        if (entry.pinned) {
            TextView pinned = new TextView(context);
            pinned.setText("已固定");
            pinned.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12);
            pinned.setTextColor(secondaryColor(context));
            pinned.setPadding(dp(context, 8), 0, 0, 0);
            row.addView(pinned);
        }
        row.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View view) {
                commit(entry);
            }
        });
        row.setOnLongClickListener(new View.OnLongClickListener() {
            @Override public boolean onLongClick(View view) {
                menuEntryId = entry.id;
                refresh(view.getContext());
                return true;
            }
        });
        return row;
    }

    private static void commit(ClipboardHistoryCompat.Entry entry) {
        if (service == null) return;
        InputConnection connection = service.getCurrentInputConnection();
        if (connection == null) return;
        connection.commitText(entry.text, 1);
        android.util.Log.i(TAG, "commit length=" + entry.text.length());
        hide();
    }

    private static View buildActions(final Context context, final ClipboardHistoryCompat.Entry entry) {
        LinearLayout actions = new LinearLayout(context);
        actions.setOrientation(LinearLayout.HORIZONTAL);
        actions.setPadding(dp(context, 16), 0, dp(context, 16), dp(context, 8));
        actions.addView(actionButton(context, entry.pinned ? "取消固定" : "固定",
                new View.OnClickListener() {
                    @Override public void onClick(View view) {
                        menuEntryId = 0;
                        ClipboardHistoryCompat.togglePin(entry.id);
                        refresh(view.getContext());
                    }
                }));
        actions.addView(actionButton(context, "删除", new View.OnClickListener() {
            @Override public void onClick(View view) {
                menuEntryId = 0;
                ClipboardHistoryCompat.delete(entry.id);
                refresh(view.getContext());
            }
        }));
        actions.addView(actionButton(context, "取消", new View.OnClickListener() {
            @Override public void onClick(View view) {
                menuEntryId = 0;
                refresh(view.getContext());
            }
        }));
        return actions;
    }

    private static TextView actionButton(Context context, String label, View.OnClickListener click) {
        TextView button = new TextView(context);
        button.setText(label);
        button.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
        button.setTextColor(accentColor(context));
        button.setPadding(dp(context, 8), dp(context, 10), dp(context, 16), dp(context, 10));
        button.setOnClickListener(click);
        return button;
    }

    private static View buildPanel(Context context, View hostArea) {
        LinearLayout root = new LinearLayout(context);
        root.setOrientation(LinearLayout.VERTICAL);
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

        LinearLayout header = new LinearLayout(context);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.setPadding(dp(context, 16), dp(context, 8), dp(context, 8), dp(context, 8));
        TextView title = new TextView(context);
        title.setText("剪贴板");
        title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13);
        title.setTextColor(secondaryColor(context));
        header.addView(title, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        TextView clear = new TextView(context);
        clear.setText("清空");
        clear.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13);
        clear.setTextColor(accentColor(context));
        clear.setPadding(dp(context, 16), dp(context, 10), dp(context, 16), dp(context, 10));
        clear.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View view) {
                ClipboardHistoryCompat.clear();
                refresh(view.getContext());
            }
        });
        header.addView(clear);

        TextView close = new TextView(context);
        close.setText("×");
        close.setTextSize(TypedValue.COMPLEX_UNIT_SP, 20);
        close.setTextColor(secondaryColor(context));
        close.setPadding(dp(context, 12), dp(context, 6), dp(context, 12), dp(context, 6));
        close.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View view) {
                hide();
            }
        });
        header.addView(close);
        root.addView(header, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        ScrollView scroll = new ScrollView(context);
        scroll.setVerticalScrollBarEnabled(true);
        scroll.setScrollbarFadingEnabled(false);
        listScroll = scroll;
        listContainer = new LinearLayout(context);
        listContainer.setOrientation(LinearLayout.VERTICAL);
        scroll.addView(listContainer, new ScrollView.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        root.addView(scroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

        emptyView = new TextView(context);
        emptyView.setText("暂无剪贴板记录");
        emptyView.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
        emptyView.setTextColor(secondaryColor(context));
        emptyView.setGravity(Gravity.CENTER);
        root.addView(emptyView, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        return root;
    }

    private static String mask(String text) {
        StringBuilder builder = new StringBuilder();
        for (int index = 0; index < text.length(); index++) builder.append('•');
        return builder.toString();
    }

    private static boolean isPasswordEditor(EditorInfo info) {
        if (info == null) return false;
        int type = info.inputType & InputType.TYPE_MASK_CLASS;
        if (type == InputType.TYPE_CLASS_TEXT) {
            int variation = info.inputType & InputType.TYPE_MASK_VARIATION;
            return variation == InputType.TYPE_TEXT_VARIATION_PASSWORD
                    || variation == InputType.TYPE_TEXT_VARIATION_WEB_PASSWORD
                    || variation == InputType.TYPE_TEXT_VARIATION_VISIBLE_PASSWORD;
        }
        return type == InputType.TYPE_CLASS_NUMBER
                && (info.inputType & InputType.TYPE_MASK_VARIATION)
                == InputType.TYPE_NUMBER_VARIATION_PASSWORD;
    }

    private static int textColor(Context context) {
        Integer candidate = candidateTextColor(context);
        if (candidate != null) return candidate;
        boolean night = (context.getResources().getConfiguration().uiMode
                & android.content.res.Configuration.UI_MODE_NIGHT_MASK)
                == android.content.res.Configuration.UI_MODE_NIGHT_YES;
        return night ? 0xFFEDEDED : 0xFF1F1F1F;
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
        return (textColor(context) & 0x00FFFFFF) | 0x99000000;
    }

    private static int separatorColor(Context context) {
        return (textColor(context) & 0x00FFFFFF) | 0x33000000;
    }

    /**
     * Same hue as body text: the keyboard theme's dashboard-active colour is the label colour on
     * a filled active button, which is near-white on light themes and unreadable here.
     */
    private static int accentColor(Context context) {
        return textColor(context);
    }

    private static int themeColor(Context context, String name, int fallback) {
        int attr = context.getResources().getIdentifier(name, "attr",
                context.getPackageName());
        if (attr == 0) return fallback;
        TypedValue value = new TypedValue();
        if (!context.getTheme().resolveAttribute(attr, value, true)) return fallback;
        if (value.type >= TypedValue.TYPE_FIRST_COLOR_INT
                && value.type <= TypedValue.TYPE_LAST_COLOR_INT) {
            return value.data;
        }
        if (value.resourceId != 0) {
            try {
                return context.getResources().getColorStateList(value.resourceId)
                        .getDefaultColor();
            } catch (Throwable unusable) {
                return fallback;
            }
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

    private static int dp(Context context, int value) {
        return (int) (value * context.getResources().getDisplayMetrics().density + 0.5f);
    }

    private static View findKeyboardArea(View decor) {
        int id = decor.getResources().getIdentifier("keyboard_area", "id",
                decor.getContext().getPackageName());
        return id == 0 ? null : decor.findViewById(id);
    }
}
