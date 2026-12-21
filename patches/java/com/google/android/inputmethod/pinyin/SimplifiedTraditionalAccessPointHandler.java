package com.google.android.inputmethod.pinyin;

import android.content.Context;

import com.google.android.apps.inputmethod.libs.framework.core.AccessPointsManager;

import java.util.Map;

/** Handles taps on the simplified/traditional shortcut in the access point bar. */
public final class SimplifiedTraditionalAccessPointHandler
        implements AccessPointsManager.IAccessPointFeatureHandler {

    private static final String STRING_ID = "id_access_point_simplified_traditional";

    private static AccessPointsManager registeredManager;
    private static SimplifiedTraditionalAccessPointHandler instance;

    private final String id;
    private final AccessPointsManager manager;

    private SimplifiedTraditionalAccessPointHandler(String id, AccessPointsManager manager) {
        this.id = id;
        this.manager = manager;
    }

    public static void register(Context context, AccessPointsManager manager) {
        if (context == null || manager == null) return;
        if (manager == registeredManager) return;
        registeredManager = manager;
        instance = new SimplifiedTraditionalAccessPointHandler(resolveId(context), manager);
        if (instance.id != null) manager.a(instance);
    }

    private static String resolveId(Context context) {
        int id = context.getResources().getIdentifier(STRING_ID, "string",
                context.getPackageName());
        return id == 0 ? null : context.getString(id);
    }

    @Override
    public boolean launchFeature(String feature, Map<String, Object> args) {
        if (id == null || !id.equals(feature)) return false;
        if (!SimplifiedTraditionalToggleKeyView.toggleFromAccessPoint()) return false;
        try {
            manager.collapseAccessPoints();
        } catch (Throwable ignored) {
            // Folding the bar must never break the conversion toggle.
        }
        return true;
    }

    @Override
    public boolean closeFeature(String feature) {
        return id != null && id.equals(feature);
    }
}
