package com.google.android.inputmethod.pinyin;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.ApplicationInfo;
import android.os.Build;
import android.content.res.Configuration;
import android.graphics.Color;
import android.inputmethodservice.InputMethodService;
import android.text.InputType;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.util.List;

/**
 * Overlay that replaces the keyboard area with the clipboard history list.
 *
 * <p>The panel is added as a child of {@code keyboard_area} so it inherits the card scale and
 * position transform for free. It owns no storage: {@link ClipboardHistoryCompat} does. Every
 * visibility change rebuilds the list from a snapshot.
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

    private ClipboardPanelCompat() {
    }

    private static boolean triggerInstalled;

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
        View view = buildPanel(area.getContext());
        ViewGroup group = (ViewGroup) area;
        group.addView(view, new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        host = area;
        panel = view;
        refresh(area.getContext());
        android.util.Log.i(TAG, "show masked=" + masked + " entries="
                + ClipboardHistoryCompat.snapshot().size());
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

    private static void refresh(Context context) {
        if (listContainer == null || emptyView == null) return;
        listContainer.removeAllViews();
        List<ClipboardHistoryCompat.Entry> entries = ClipboardHistoryCompat.snapshot();
        boolean empty = entries.isEmpty();
        if (listScroll != null) listScroll.setVisibility(empty ? View.GONE : View.VISIBLE);
        emptyView.setVisibility(empty ? View.VISIBLE : View.GONE);
        int textColor = textColor(context, true);
        for (int index = 0; index < entries.size(); index++) {
            final ClipboardHistoryCompat.Entry entry = entries.get(index);
            TextView row = new TextView(context);
            row.setText(masked ? mask(entry.text) : entry.text);
            row.setMaxLines(2);
            row.setEllipsize(TextUtils.TruncateAt.END);
            row.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16);
            row.setTextColor(textColor);
            row.setPadding(dp(context, 16), dp(context, 12), dp(context, 16), dp(context, 12));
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
            listContainer.addView(row, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            if (entry.id == menuEntryId) {
                listContainer.addView(buildActions(context, entry));
            }
            if (index < entries.size() - 1) {
                View line = new View(context);
                line.setBackgroundColor((textColor & 0x00FFFFFF) | 0x33000000);
                listContainer.addView(line, new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, dp(context, 1))));
            }
        }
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
        button.setPadding(dp(context, 8), dp(context, 6), dp(context, 16), dp(context, 6));
        button.setOnClickListener(click);
        return button;
    }

    private static int accentColor(Context context) {
        boolean night = (context.getResources().getConfiguration().uiMode
                & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        return night ? 0xFF8AB4F8 : 0xFF1A73E8;
    }

    private static Context context() {
        if (panel != null) return panel.getContext();
        if (host != null) return host.getContext();
        return service;
    }

    private static View buildPanel(Context context) {
        LinearLayout root = new LinearLayout(context);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setClickable(true);
        root.setBackgroundColor(surfaceColor(context));

        LinearLayout header = new LinearLayout(context);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.setPadding(dp(context, 16), dp(context, 8), dp(context, 8), dp(context, 8));
        TextView title = new TextView(context);
        title.setText("剪贴板");
        title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
        title.setTextColor(textColor(context, false));
        header.addView(title, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        TextView clear = new TextView(context);
        clear.setText("清空");
        clear.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13);
        clear.setTextColor(textColor(context, false));
        clear.setPadding(dp(context, 12), dp(context, 6), dp(context, 12), dp(context, 6));
        clear.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View view) {
                ClipboardHistoryCompat.clear();
                refresh(view.getContext());
            }
        });
        header.addView(clear);
        root.addView(header, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        ScrollView scroll = new ScrollView(context);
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
        emptyView.setTextColor(textColor(context, false));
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

    private static int surfaceColor(Context context) {
        boolean night = (context.getResources().getConfiguration().uiMode
                & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        return night ? 0xFF1F1F1F : 0xFFF7F7F7;
    }

    private static int textColor(Context context, boolean primary) {
        boolean night = (context.getResources().getConfiguration().uiMode
                & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        if (night) return primary ? 0xFFEDEDED : 0xFF9E9E9E;
        return primary ? 0xFF1F1F1F : 0xFF6B6B6B;
    }

    private static int resolveColor(Context context, int attr, int fallback) {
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

    private static int dp(Context context, int value) {
        return (int) (value * context.getResources().getDisplayMetrics().density + 0.5f);
    }

    private static View findKeyboardArea(View decor) {
        int id = decor.getResources().getIdentifier("keyboard_area", "id",
                decor.getContext().getPackageName());
        return id == 0 ? null : decor.findViewById(id);
    }
}
