package com.google.android.inputmethod.pinyin;

import android.content.ContentResolver;
import android.database.ContentObserver;
import android.net.Uri;

public final class ProviderObserverCompatHostTest {
    private static void check(boolean condition, String message) {
        if (!condition) throw new AssertionError(message);
    }

    public static void main(String[] args) {
        ContentResolver resolver = new ContentResolver();
        Uri uri = new Uri();
        ContentObserver observer = new ContentObserver();

        check(ProviderObserverCompat.register(resolver, uri, observer),
                "registration should report success");
        check(ContentResolver.registerCalls == 1, "registration should call the platform once");
        check(!ContentResolver.lastNotifyForDescendants,
                "registration should keep notifyForDescendants false");

        ContentResolver.registerFailure = new SecurityException("missing provider");
        check(!ProviderObserverCompat.register(resolver, uri, observer),
                "missing provider SecurityException should return false");

        ContentResolver.registerFailure = new IllegalArgumentException("unknown authority");
        check(!ProviderObserverCompat.register(resolver, uri, observer),
                "unknown authority IllegalArgumentException should return false");

        ContentResolver.registerFailure = new IllegalStateException("unexpected");
        boolean propagated = false;
        try {
            ProviderObserverCompat.register(resolver, uri, observer);
        } catch (IllegalStateException expected) {
            propagated = true;
        }
        check(propagated, "unrelated runtime failures must still propagate");
        ContentResolver.registerFailure = null;

        ContentResolver.unregisterFailure = new SecurityException("missing provider");
        ProviderObserverCompat.unregister(resolver, observer);
        ContentResolver.unregisterFailure = new IllegalArgumentException("unknown authority");
        ProviderObserverCompat.unregister(resolver, observer);
        ContentResolver.unregisterFailure = new IllegalStateException("unexpected");
        propagated = false;
        try {
            ProviderObserverCompat.unregister(resolver, observer);
        } catch (IllegalStateException expected) {
            propagated = true;
        }
        check(propagated, "unrelated unregister failures must still propagate");

        System.out.println("ProviderObserverCompat host tests passed");
    }
}
