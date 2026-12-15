package com.google.android.inputmethod.pinyin.floatingcardfixture;

import android.app.Activity;
import android.content.Intent;
import android.graphics.Rect;
import android.os.Bundle;
import android.text.InputType;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.LinearLayout;

/**
 * Hosts a text field, a password field and a field that opts out of autofill, so a device test can
 * put the keyboard on layouts that differ in row count and can reach the quick bar without an
 * autofill chip occupying the candidate strip.
 *
 * <p>The field to focus comes from the {@code field} string extra, so the test never needs screen
 * coordinates: launching with {@code --es field password} is enough to switch layouts.
 */
public final class FloatingCardFixtureActivity extends Activity {
    private static final String TAG = "FloatingCardFixture";
    private static final String EXTRA_FIELD = "field";

    private EditText textField;
    private EditText passwordField;
    private EditText plainField;

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        float density = getResources().getDisplayMetrics().density;
        int padding = Math.round(24 * density);
        LinearLayout column = new LinearLayout(this);
        column.setOrientation(LinearLayout.VERTICAL);
        column.setPadding(padding, padding, padding, padding);

        textField = new EditText(this);
        textField.setSingleLine(true);
        textField.setInputType(InputType.TYPE_CLASS_TEXT);
        column.addView(textField, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, Math.round(56 * density)));

        passwordField = new EditText(this);
        passwordField.setSingleLine(true);
        passwordField.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD);
        LinearLayout.LayoutParams passwordParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, Math.round(56 * density));
        passwordParams.topMargin = padding;
        column.addView(passwordField, passwordParams);

        plainField = new EditText(this);
        plainField.setSingleLine(true);
        plainField.setInputType(InputType.TYPE_CLASS_TEXT);
        if (android.os.Build.VERSION.SDK_INT >= 26) {
            plainField.setImportantForAutofill(View.IMPORTANT_FOR_AUTOFILL_NO_EXCLUDE_DESCENDANTS);
        }
        LinearLayout.LayoutParams plainParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, Math.round(56 * density));
        plainParams.topMargin = padding;
        column.addView(plainField, plainParams);

        setContentView(column);
        focusRequestedField(getIntent());
    }

    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        focusRequestedField(intent);
    }

    private void focusRequestedField(Intent intent) {
        String name = intent == null ? null : intent.getStringExtra(EXTRA_FIELD);
        final EditText target = "password".equals(name) ? passwordField
                : "plain".equals(name) ? plainField : textField;
        final String label = target == passwordField ? "password"
                : target == plainField ? "plain" : "text";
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
