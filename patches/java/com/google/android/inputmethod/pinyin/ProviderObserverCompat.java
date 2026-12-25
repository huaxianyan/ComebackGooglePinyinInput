package com.google.android.inputmethod.pinyin;

import android.content.ContentResolver;
import android.database.ContentObserver;
import android.net.Uri;

/**
 * Guards optional system providers that OEM builds may remove. Android 17 throws
 * from registerContentObserver when the provider is unavailable, which must not
 * abort optional feature setup.
 */
public final class ProviderObserverCompat {
    private ProviderObserverCompat() {}

    public static boolean register(ContentResolver resolver, Uri uri, ContentObserver observer) {
        try {
            resolver.registerContentObserver(uri, false, observer);
            return true;
        } catch (SecurityException | IllegalArgumentException unavailable) {
            return false;
        }
    }

    public static void unregister(ContentResolver resolver, ContentObserver observer) {
        try {
            resolver.unregisterContentObserver(observer);
        } catch (SecurityException | IllegalArgumentException unavailable) {
        }
    }
}
