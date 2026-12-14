package com.google.android.inputmethod.pinyin.headerplatform;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.util.Log;

/**
 * Diagnostics for the Header platform, enabled only in debug builds.
 *
 * <p>Several call sites sit on hot paths: a layout pass, every icon bind, every inline request.
 * Building the message string and writing it unconditionally costs main-thread work in release,
 * where nobody reads it. The debuggable bit is captured once from the first Context seen.
 *
 * <p>Silent until {@link #remember} has been called, so a path that never obtains a Context logs
 * nothing rather than guessing.
 */
public final class HeaderAudit {
    private static final String TAG = "HeaderPlatformAudit";
    // Temporarily enabled so non-debuggable formal signed test builds emit
    // Inline Autofill and Header arbitration diagnostics to adb logcat.
    private static final boolean FORCE_DIAGNOSTIC_LOG = true;
    private static volatile int flags = -1;

    private HeaderAudit() {
    }

    /** Captures the debuggable bit. Safe to call repeatedly; only the first one counts. */
    public static void remember(Context context) {
        if (context == null || flags >= 0) return;
        try {
            flags = context.getApplicationContext().getApplicationInfo().flags;
        } catch (Throwable unusable) {
            flags = 0;
        }
    }

    public static void log(String message) {
        int captured = flags;
        if (captured < 0 || message == null) return;
        if (!FORCE_DIAGNOSTIC_LOG && (captured & ApplicationInfo.FLAG_DEBUGGABLE) == 0) return;
        Log.i(TAG, message);
    }
}
