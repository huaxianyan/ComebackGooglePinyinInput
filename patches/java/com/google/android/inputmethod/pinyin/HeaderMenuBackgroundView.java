package com.google.android.inputmethod.pinyin;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.preference.PreferenceManager;
import android.util.AttributeSet;
import android.widget.ImageView;

/** Native menu chrome: plain keyboards use an opaque main-area color. */
public final class HeaderMenuBackgroundView extends ImageView
        implements SharedPreferences.OnSharedPreferenceChangeListener {
    private final float borderedAlpha;
    private final String borderKey;
    private SharedPreferences preferences;

    public HeaderMenuBackgroundView(Context context, AttributeSet attrs) {
        super(context, attrs);
        borderedAlpha = getAlpha();
        borderKey = context.getString(context.getResources().getIdentifier(
                "pref_key_enable_key_border", "string", context.getPackageName()));
    }

    private static boolean isUserLocked(Context context) {
        if (context == null || android.os.Build.VERSION.SDK_INT < android.os.Build.VERSION_CODES.N) {
            return false;
        }
        android.os.UserManager users =
                context.getSystemService(android.os.UserManager.class);
        return users != null && !users.isUserUnlocked();
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (isUserLocked(getContext())) {
            setAlpha(1.0f);
            return;
        }
        preferences = PreferenceManager.getDefaultSharedPreferences(getContext());
        preferences.registerOnSharedPreferenceChangeListener(this);
        updateOpacity();
    }

    @Override protected void onDraw(Canvas canvas) {
        ensurePreferencesBound();
        super.onDraw(canvas);
    }

    private void ensurePreferencesBound() {
        if (preferences != null || isUserLocked(getContext())) return;
        preferences = PreferenceManager.getDefaultSharedPreferences(getContext());
        preferences.registerOnSharedPreferenceChangeListener(this);
        updateOpacity();
    }

    @Override protected void onDetachedFromWindow() {
        if (preferences != null) {
            preferences.unregisterOnSharedPreferenceChangeListener(this);
            preferences = null;
        }
        super.onDetachedFromWindow();
    }

    @Override public void onSharedPreferenceChanged(SharedPreferences prefs, String key) {
        if (borderKey.equals(key)) updateOpacity();
    }

    private void updateOpacity() {
        if (preferences == null) {
            setAlpha(1.0f);
            return;
        }
        setAlpha(preferences.getBoolean(borderKey, false) ? borderedAlpha : 1.0f);
    }
}
