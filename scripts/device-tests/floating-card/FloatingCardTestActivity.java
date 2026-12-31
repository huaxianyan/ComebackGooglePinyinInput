package com.google.android.inputmethod.pinyin.floatingcardtest;

import android.app.Activity;
import android.content.ClipData;
import android.content.ClipDescription;
import android.content.ClipboardManager;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Build;
import android.os.Bundle;
import android.text.InputType;
import android.util.Log;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

/**
 * Hosts a text field, a password field and a field that opts out of autofill, so a device test can
 * put the keyboard on layouts that differ in row count and can reach the quick bar without an
 * autofill chip occupying the candidate strip.
 *
 * <p>The field to focus comes from the {@code field} string extra, so the test never needs screen
 * coordinates: launching with {@code --es field password} is enough to switch layouts.
 */
public final class FloatingCardTestActivity extends Activity {
    private static final String TAG = "FloatingCardTest";
    private static final String EXTRA_FIELD = "field";
    private static final String EXTRA_SENSITIVE_CLIP = "sensitiveClip";
    private static final String EXTRA_COPY_TEXT = "copyText";
    private static final String SENSITIVE_CLIP_TEXT = "1234567890abcdef";

    private static final int COLOR_BACKGROUND = Color.parseColor("#F3F6F2");
    private static final int COLOR_SURFACE = Color.parseColor("#FFFFFF");
    private static final int COLOR_FIELD = Color.parseColor("#F0F4EF");
    private static final int COLOR_OUTLINE = Color.parseColor("#DEE7E0");
    private static final int COLOR_PRIMARY = Color.parseColor("#2D6A55");
    private static final int COLOR_PRIMARY_SOFT = Color.parseColor("#DCEBE2");
    private static final int COLOR_TEXT = Color.parseColor("#18251F");
    private static final int COLOR_TEXT_SECONDARY = Color.parseColor("#64736C");
    private static final int COLOR_HINT = Color.parseColor("#8B9992");

    private float density;
    private EditText textField;
    private EditText passwordField;
    private EditText plainField;
    private EditText focusedField;

    @Override
    protected void onCreate(Bundle state) {
        setTheme(android.R.style.Theme_Material_Light_NoActionBar);
        super.onCreate(state);
        density = getResources().getDisplayMetrics().density;
        configureWindow();

        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        scroll.setBackgroundColor(COLOR_BACKGROUND);
        scroll.setClipToPadding(false);

        LinearLayout column = new LinearLayout(this);
        column.setOrientation(LinearLayout.VERTICAL);
        column.setPadding(dp(20), dp(10), dp(20), dp(18));
        scroll.addView(column, new ScrollView.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        scroll.setOnApplyWindowInsetsListener((view, insets) -> {
            int top;
            int bottom;
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                android.graphics.Insets bars = insets.getInsets(
                        WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
                android.graphics.Insets ime = insets.getInsets(WindowInsets.Type.ime());
                top = bars.top;
                bottom = Math.max(bars.bottom, ime.bottom);
            } else {
                top = insets.getSystemWindowInsetTop();
                bottom = insets.getSystemWindowInsetBottom();
            }
            view.setPadding(0, top, 0, bottom);
            if (focusedField != null && bottom > 0) {
                focusedField.post(() -> focusedField.requestRectangleOnScreen(
                        new Rect(0, 0, 0, dp(12)), true));
            }
            return insets;
        });
        setContentView(scroll);

        column.addView(buildHeader(), new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        textField = createField(InputType.TYPE_CLASS_TEXT, "在这里输入文字");
        passwordField = createField(
                InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD,
                "密码输入不会进入剪贴板历史");
        plainField = createField(InputType.TYPE_CLASS_TEXT, "此输入框不参与系统自动填充");
        if (Build.VERSION.SDK_INT >= 26) {
            plainField.setImportantForAutofill(View.IMPORTANT_FOR_AUTOFILL_NO_EXCLUDE_DESCENDANTS);
        }

        addCard(column, "普通文本", textField, dp(16));
        addCard(column, "密码", passwordField, dp(10));
        addCard(column, "纯文本", plainField, dp(10));

        TextView footer = new TextView(this);
        footer.setText("仅用于本机功能测试");
        footer.setTextColor(COLOR_TEXT_SECONDARY);
        footer.setTextSize(12);
        footer.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams footerParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        footerParams.topMargin = dp(14);
        column.addView(footer, footerParams);

        focusRequestedField(getIntent());
        publishPlainClip(getIntent());
        final Intent initialIntent = getIntent();
        textField.postDelayed(() -> publishSensitiveClip(initialIntent), 2000);
    }

    private void configureWindow() {
        Window window = getWindow();
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            window.setStatusBarColor(Color.TRANSPARENT);
            window.setNavigationBarColor(Color.TRANSPARENT);
            window.setDecorFitsSystemWindows(false);
            WindowInsetsController controller = window.getInsetsController();
            if (controller != null) {
                int lightBars = WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS
                        | WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS;
                controller.setSystemBarsAppearance(lightBars, lightBars);
            }
        } else {
            window.setStatusBarColor(COLOR_BACKGROUND);
            window.setNavigationBarColor(COLOR_BACKGROUND);
            int flags = View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR;
            if (Build.VERSION.SDK_INT >= 26) {
                flags |= View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR;
            }
            window.getDecorView().setSystemUiVisibility(flags);
        }
    }

    private View buildHeader() {
        LinearLayout header = new LinearLayout(this);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);

        TextView mark = new TextView(this);
        mark.setText("拼");
        mark.setTextColor(Color.WHITE);
        mark.setTextSize(22);
        mark.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
        mark.setGravity(Gravity.CENTER);
        mark.setBackground(rounded(COLOR_PRIMARY, 15, 0, 0));
        header.addView(mark, new LinearLayout.LayoutParams(dp(46), dp(46)));

        LinearLayout text = new LinearLayout(this);
        text.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams textParams = new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        textParams.leftMargin = dp(12);
        header.addView(text, textParams);

        LinearLayout titleRow = new LinearLayout(this);
        titleRow.setOrientation(LinearLayout.HORIZONTAL);
        titleRow.setGravity(Gravity.CENTER_VERTICAL);

        TextView title = new TextView(this);
        title.setText("输入测试");
        title.setTextColor(COLOR_TEXT);
        title.setTextSize(24);
        title.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
        titleRow.addView(title);

        TextView badge = new TextView(this);
        badge.setText("测试页");
        badge.setTextColor(COLOR_PRIMARY);
        badge.setTextSize(11);
        badge.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        badge.setGravity(Gravity.CENTER);
        badge.setBackground(rounded(COLOR_PRIMARY_SOFT, 99, 0, 0));
        LinearLayout.LayoutParams badgeParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, dp(22));
        badgeParams.leftMargin = dp(8);
        badge.setPadding(dp(8), 0, dp(8), 0);
        titleRow.addView(badge, badgeParams);
        text.addView(titleRow);

        TextView subtitle = new TextView(this);
        subtitle.setText("验证键盘、候选、剪贴板与悬浮功能");
        subtitle.setTextColor(COLOR_TEXT_SECONDARY);
        subtitle.setTextSize(13);
        LinearLayout.LayoutParams subtitleParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        subtitleParams.topMargin = dp(2);
        text.addView(subtitle, subtitleParams);
        return header;
    }

    private EditText createField(int inputType, String hint) {
        EditText field = new EditText(this);
        field.setSingleLine(true);
        field.setInputType(inputType);
        field.setHint(hint);
        field.setHintTextColor(COLOR_HINT);
        field.setTextColor(COLOR_TEXT);
        field.setTextSize(15);
        field.setGravity(Gravity.CENTER_VERTICAL);
        field.setBackground(inputBackground());
        field.setPadding(dp(14), 0, dp(14), 0);
        field.setSelectAllOnFocus(false);
        return field;
    }

    private void addCard(LinearLayout column, String labelText, EditText field, int topMargin) {
        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(dp(14), dp(12), dp(14), dp(14));
        card.setBackground(rounded(COLOR_SURFACE, 20, COLOR_OUTLINE, 1));
        card.setElevation(dp(1));

        TextView label = new TextView(this);
        label.setText(labelText);
        label.setTextColor(COLOR_PRIMARY);
        label.setTextSize(13);
        label.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        card.addView(label, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        LinearLayout.LayoutParams fieldParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(46));
        fieldParams.topMargin = dp(8);
        card.addView(field, fieldParams);

        LinearLayout.LayoutParams cardParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        cardParams.topMargin = topMargin;
        column.addView(card, cardParams);
    }

    private StateListDrawable inputBackground() {
        StateListDrawable states = new StateListDrawable();
        states.addState(new int[] {android.R.attr.state_focused},
                rounded(COLOR_SURFACE, 12, COLOR_PRIMARY, 1.5f));
        states.addState(new int[] {}, rounded(COLOR_FIELD, 12, COLOR_OUTLINE, 1));
        return states;
    }

    private GradientDrawable rounded(int color, float radiusDp, int strokeColor, float strokeDp) {
        GradientDrawable drawable = new GradientDrawable();
        drawable.setShape(GradientDrawable.RECTANGLE);
        drawable.setColor(color);
        drawable.setCornerRadius(dp(radiusDp));
        if (strokeColor != 0) {
            drawable.setStroke(Math.max(1, Math.round(dp(strokeDp))), strokeColor);
        }
        return drawable;
    }

    private int dp(float value) {
        return Math.round(value * density);
    }

    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        focusRequestedField(intent);
        publishPlainClip(intent);
        publishSensitiveClip(intent);
    }

    private void publishPlainClip(Intent intent) {
        if (intent == null) return;
        String text = intent.getStringExtra(EXTRA_COPY_TEXT);
        if (text == null || text.isEmpty()) return;
        ClipboardManager clipboard = getSystemService(ClipboardManager.class);
        clipboard.setPrimaryClip(ClipData.newPlainText("copy", text));
        Log.i(TAG, "plainClip published length=" + text.length());
    }

    /**
     * Mirrors a password manager marking a clip as sensitive, so the test can assert the history
     * skips it. Only on API 33+ where the extended description bundle is typed.
     */
    private void publishSensitiveClip(Intent intent) {
        if (intent == null || !intent.getBooleanExtra(EXTRA_SENSITIVE_CLIP, false)) return;
        if (Build.VERSION.SDK_INT < 33) return;
        ClipboardManager clipboard = getSystemService(ClipboardManager.class);
        ClipData clip = ClipData.newPlainText("sensitive", SENSITIVE_CLIP_TEXT);
        android.os.PersistableBundle extras = new android.os.PersistableBundle();
        extras.putBoolean(ClipDescription.EXTRA_IS_SENSITIVE, true);
        clip.getDescription().setExtras(extras);
        clipboard.setPrimaryClip(clip);
        Log.i(TAG, "sensitiveClip published length=" + SENSITIVE_CLIP_TEXT.length());
    }

    private void focusRequestedField(Intent intent) {
        String name = intent == null ? null : intent.getStringExtra(EXTRA_FIELD);
        final EditText target = "password".equals(name) ? passwordField
                : "plain".equals(name) ? plainField : textField;
        final String label = target == passwordField ? "password"
                : target == plainField ? "plain" : "text";
        focusedField = target;
        target.post(() -> {
            target.requestFocus();
            InputMethodManager manager = getSystemService(InputMethodManager.class);
            manager.showSoftInput(target, InputMethodManager.SHOW_IMPLICIT);
            report(label, target);
        });
    }

    private void report(String name, View view) {
        int[] location = new int[2];
        view.getLocationOnScreen(location);
        Rect rect = new Rect(location[0], location[1],
                location[0] + view.getWidth(), location[1] + view.getHeight());
        Log.i(TAG, "field=" + name + " rect=" + rect.toShortString()
                + " focused=" + view.hasFocus());
    }
}
