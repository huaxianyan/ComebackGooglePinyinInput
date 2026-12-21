package com.google.android.inputmethod.pinyin;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyView;
import com.google.android.apps.inputmethod.libs.framework.keyboard.widget.AccessPointsBar;

import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * Header pinned-entry controller shared by Chinese and non-Chinese prime headers.
 *
 * <p>Only the native Chinese header owns the Simplified/Traditional toggle slot. Other headers
 * mount a hidden host so valid pinned entries stay available without adding the legacy toggle
 * to layouts that never had it.
 */
public final class SimplifiedTraditionalToggleKeyView extends SoftKeyView
        implements SharedPreferences.OnSharedPreferenceChangeListener,
        ViewTreeObserver.OnPreDrawListener, Runnable {
    private static final String PREFERENCES = "floating_keyboard_preferences";
    private static final String SHORTCUTS_KEY = "shortcuts";
    private static final String PINNED_KEY = "pinned";
    private static final String LEGACY_PINNED_ID = "access_point_simplified_traditional";
    private static final String EDIT_ENTRY_TAG = "floating_edit_entry";
    private static final String ICON_TAG = ".icon";
    private static final WeakHashMap<ViewGroup, WeakReference<TextView>> TOOLBAR_LABELS =
            new WeakHashMap<>();
    private static final WeakHashMap<ViewGroup, WeakReference<View>> TOOLBAR_ICONS =
            new WeakHashMap<>();
    private static volatile String latestHeaderLabelText;
    private static final String ACCESS_POINT_BACKGROUND_TAG = ".icon.access-point-item";

    private static final String[] LEFT_SLOT_IDS = {
            "key_pos_header_access_points_menu",
            "key_pos_header_lang_1",
            "key_pos_header_lang_2",
    };
    private static final String ACCESS_POINTS_OVERLAY_ID = "access_points_overlay_view";
    private static final String VOICE_SLOT_ID = "key_pos_header_voice";

    private static final List<WeakReference<SimplifiedTraditionalToggleKeyView>> ACTIVE =
            new ArrayList<WeakReference<SimplifiedTraditionalToggleKeyView>>();

    private final Map<String, View> extraViews = new HashMap<String, View>();
    private final Map<String, Object> extraEntries = new HashMap<String, Object>();
    private boolean selfSuppressed;
    private boolean attaching;
    private boolean extrasBound;
    private boolean headerIdsResolved;
    private int voiceSlotId;
    private int overlaySlotId;
    private int legacyToggleSlotId;
    private final int[] leftSlotIds = new int[LEFT_SLOT_IDS.length];
    private final List<String> geometryHidden = new ArrayList<String>();

    private SharedPreferences preferences;
    private android.widget.TextView nativeHeaderLabel;
    private int nativeHeaderLabelAlpha;
    private int entryIconId;
    private Drawable syncedHeaderBackground;
    private List<String> visiblePinnedHighToLow = Collections.emptyList();
    private boolean geometryHiddenEdit;
    private boolean refreshPosted;
    private String lastSignature = "";

    public SimplifiedTraditionalToggleKeyView(Context context) {
        super(context);
    }

    public SimplifiedTraditionalToggleKeyView(Context context, AttributeSet attrs) {
        super(context, attrs);
    }

    public SimplifiedTraditionalToggleKeyView(Context context, AttributeSet attrs,
            int defStyleAttr) {
        super(context, attrs, defStyleAttr);
    }

    private static boolean isUserLocked(Context context) {
        if (context == null || android.os.Build.VERSION.SDK_INT < android.os.Build.VERSION_CODES.N) {
            return false;
        }
        android.os.UserManager users =
                context.getSystemService(android.os.UserManager.class);
        return users != null && !users.isUserUnlocked();
    }

    /** Same metadata opacity as the native Header icon while the entry is pinned. */
    public static void applyNativeHeaderLabel(android.widget.TextView label, int iconAlpha) {
        if (label.getParent() instanceof SimplifiedTraditionalToggleKeyView) {
            ((SimplifiedTraditionalToggleKeyView) label.getParent())
                    .bindNativeHeaderLabel(label, iconAlpha);
        }
    }

    private void bindNativeHeaderLabel(android.widget.TextView label, int iconAlpha) {
        if (!ownsLegacyToggleSlot()) return;
        nativeHeaderLabel = label;
        nativeHeaderLabelAlpha = iconAlpha;
        CharSequence text = label.getText();
        if (text != null && text.length() > 0) latestHeaderLabelText = text.toString();
        applyNativeHeaderLabelState(isLegacyEntryPinned());
    }

    private void applyNativeHeaderLabelState(boolean pinned) {
        if (nativeHeaderLabel == null) return;
        nativeHeaderLabel.setAlpha(pinned ? nativeHeaderLabelAlpha / 255.0f : 1.0f);
    }

    private boolean isLegacyEntryPinned() {
        if (isUserLocked(getContext())) return true;
        List<String> pinned = AccessPointsOrder.currentPinnedIds();
        if (!pinned.isEmpty()) return pinned.contains(LEGACY_PINNED_ID);
        try {
            SharedPreferences prefs =
                    getContext().getSharedPreferences(PREFERENCES, Context.MODE_PRIVATE);
            if (prefs.contains(PINNED_KEY)) {
                String raw = prefs.getString(PINNED_KEY, "");
                if (raw != null) {
                    for (String id : raw.split("\\|")) {
                        if (LEGACY_PINNED_ID.equals(id)) return true;
                    }
                }
                return false;
            }
        } catch (Throwable ignored) {
            // Fall through to the legacy preference when the new file cannot be read.
        }
        return AccessPointsOrder.readLegacyToggle(getContext());
    }

    static void refreshAllPins() {
        List<SimplifiedTraditionalToggleKeyView> copy =
                new ArrayList<SimplifiedTraditionalToggleKeyView>();
        synchronized (ACTIVE) {
            Iterator<WeakReference<SimplifiedTraditionalToggleKeyView>> iterator =
                    ACTIVE.iterator();
            while (iterator.hasNext()) {
                SimplifiedTraditionalToggleKeyView view = iterator.next().get();
                if (view == null) iterator.remove();
                else copy.add(view);
            }
        }
        for (SimplifiedTraditionalToggleKeyView view : copy) view.refreshPinnedState();
    }

    /** Whether the current header owns the Chinese simplified/traditional toggle slot. */
    public static boolean hasActiveHeader() {
        synchronized (ACTIVE) {
            Iterator<WeakReference<SimplifiedTraditionalToggleKeyView>> iterator =
                    ACTIVE.iterator();
            while (iterator.hasNext()) {
                SimplifiedTraditionalToggleKeyView view = iterator.next().get();
                if (view == null) iterator.remove();
                else if (view.isAttachedToWindow() && view.ownsLegacyToggleSlot()) return true;
            }
        }
        return false;
    }

    /** Gives the unpinned toolbar entry the same label style as the pinned header key. */
    public static void bindAccessPointEntry(View root, String entryId) {
        try {
            Context context = root.getContext();
            String pkg = context.getPackageName();
            int hostId = context.getResources().getIdentifier("host", "id", pkg);
            if (hostId == 0) return;
            View hostView = root.findViewById(hostId);
            if (!(hostView instanceof ViewGroup)) return;
            ViewGroup host = (ViewGroup) hostView;
            int iconId = context.getResources().getIdentifier("icon", "id", pkg);
            View icon = iconId != 0 ? host.findViewById(iconId) : null;
            int labelId = context.getResources().getIdentifier("label", "id", pkg);
            if (!LEGACY_PINNED_ID.equals(entryId)) {
                removeToolbarLabel(host, labelId);
                if (icon != null && icon.getVisibility() != View.VISIBLE) {
                    icon.setVisibility(View.VISIBLE);
                }
                return;
            }
            TextView label = null;
            if (labelId != 0) {
                View existing = host.findViewById(labelId);
                if (existing instanceof TextView) label = (TextView) existing;
            }
            if (label == null || label.getParent() != host) {
                int layoutId = context.getResources().getIdentifier(
                        "softkey_header_action_label", "layout", pkg);
                if (layoutId == 0) return;
                View inflated = LayoutInflater.from(context).inflate(layoutId, host, false);
                if (!(inflated instanceof TextView)) return;
                label = (TextView) inflated;
                if (labelId != 0) label.setId(labelId);
                FrameLayout.LayoutParams params = new FrameLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT,
                        ViewGroup.LayoutParams.MATCH_PARENT);
                params.gravity = Gravity.CENTER;
                label.setGravity(Gravity.CENTER);
                label.setVisibility(View.VISIBLE);
                label.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
                label.setAlpha(toolbarLabelAlpha(context) / 255.0f);
                host.addView(label, params);
            }
            if (icon != null) icon.setVisibility(View.INVISIBLE);
            TOOLBAR_LABELS.put(host, new WeakReference<TextView>(label));
            if (icon != null) {
                TOOLBAR_ICONS.put(host, new WeakReference<View>(icon));
            } else {
                TOOLBAR_ICONS.remove(host);
            }
            updateToolbarLabel(host, label, icon);
        } catch (Throwable ignored) {
            // The native toolbar item remains usable if styling cannot be applied.
        }
    }

    private static void removeToolbarLabel(ViewGroup host, int labelId) {
        TOOLBAR_LABELS.remove(host);
        TOOLBAR_ICONS.remove(host);
        if (labelId == 0) return;
        View existing = host.findViewById(labelId);
        if (existing instanceof TextView && existing.getParent() == host) {
            host.removeView(existing);
        }
    }

    private static void updateToolbarLabel(ViewGroup host, TextView label, View icon) {
        if (icon != null && icon.getVisibility() != View.INVISIBLE) {
            icon.setVisibility(View.INVISIBLE);
        }
        String text = currentToolbarLabelText(host.getContext());
        if (text != null && !text.contentEquals(label.getText())) label.setText(text);
    }

    private static void syncToolbarLabels() {
        if (TOOLBAR_LABELS.isEmpty()) return;
        Iterator<Map.Entry<ViewGroup, WeakReference<TextView>>> iterator =
                TOOLBAR_LABELS.entrySet().iterator();
        while (iterator.hasNext()) {
            Map.Entry<ViewGroup, WeakReference<TextView>> entry = iterator.next();
            ViewGroup host = entry.getKey();
            TextView label = entry.getValue().get();
            if (host == null || label == null || label.getParent() != host) {
                iterator.remove();
                if (host != null) TOOLBAR_ICONS.remove(host);
                continue;
            }
            WeakReference<View> iconRef = TOOLBAR_ICONS.get(host);
            updateToolbarLabel(host, label, iconRef == null ? null : iconRef.get());
        }
    }

    private static String currentToolbarLabelText(Context context) {
        synchronized (ACTIVE) {
            for (int i = ACTIVE.size() - 1; i >= 0; i--) {
                SimplifiedTraditionalToggleKeyView view = ACTIVE.get(i).get();
                if (view == null || !view.isAttachedToWindow()) continue;
                if (!view.ownsLegacyToggleSlot() || view.nativeHeaderLabel == null) continue;
                CharSequence text = view.nativeHeaderLabel.getText();
                if (text != null && text.length() > 0) return text.toString();
            }
        }
        if (latestHeaderLabelText != null) return latestHeaderLabelText;
        int resId = context.getResources().getIdentifier(
                "label_simplified_chinese_mode", "string", context.getPackageName());
        return resId == 0 ? null : context.getString(resId);
    }

    private static int toolbarLabelAlpha(Context context) {
        synchronized (ACTIVE) {
            for (int i = ACTIVE.size() - 1; i >= 0; i--) {
                SimplifiedTraditionalToggleKeyView view = ACTIVE.get(i).get();
                if (view != null && view.isAttachedToWindow() && view.ownsLegacyToggleSlot()
                        && view.nativeHeaderLabelAlpha > 0) {
                    return view.nativeHeaderLabelAlpha;
                }
            }
        }
        int attrId = context.getResources().getIdentifier(
                "IconAlpha", "attr", context.getPackageName());
        if (attrId != 0) {
            TypedValue value = new TypedValue();
            if (context.getTheme().resolveAttribute(attrId, value, true)) {
                if (value.type == TypedValue.TYPE_INT_DEC) return value.data;
                if (value.type == TypedValue.TYPE_FLOAT) {
                    return Math.round(value.getFloat() * 255.0f);
                }
            }
        }
        return 153;
    }

    /** Toggles conversion through the hidden native header key while it is unpinned. */
    public static boolean toggleFromAccessPoint() {
        List<SimplifiedTraditionalToggleKeyView> copy =
                new ArrayList<SimplifiedTraditionalToggleKeyView>();
        synchronized (ACTIVE) {
            Iterator<WeakReference<SimplifiedTraditionalToggleKeyView>> iterator =
                    ACTIVE.iterator();
            while (iterator.hasNext()) {
                SimplifiedTraditionalToggleKeyView view = iterator.next().get();
                if (view == null) iterator.remove();
                else copy.add(view);
            }
        }
        for (int i = copy.size() - 1; i >= 0; i--) {
            SimplifiedTraditionalToggleKeyView view = copy.get(i);
            if (!view.isAttachedToWindow() || !view.ownsLegacyToggleSlot()) continue;
            if (view.performClick()) return true;
        }
        return false;
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        ensureHeaderIds();
        synchronized (ACTIVE) {
            ACTIVE.add(new WeakReference<SimplifiedTraditionalToggleKeyView>(this));
        }
        getViewTreeObserver().addOnPreDrawListener(this);
        attaching = true;
        try {
            ensurePreferencesBound();
            if (preferences == null) refreshPinnedState();
        } finally {
            attaching = false;
        }
        scheduleRefresh();
    }

    @Override
    protected void onDetachedFromWindow() {
        removeCallbacks(this);
        refreshPosted = false;
        attaching = false;
        ViewTreeObserver observer = getViewTreeObserver();
        if (observer.isAlive()) observer.removeOnPreDrawListener(this);
        if (preferences != null) {
            preferences.unregisterOnSharedPreferenceChangeListener(this);
            preferences = null;
        }
        synchronized (ACTIVE) {
            Iterator<WeakReference<SimplifiedTraditionalToggleKeyView>> iterator =
                    ACTIVE.iterator();
            while (iterator.hasNext()) {
                SimplifiedTraditionalToggleKeyView view = iterator.next().get();
                if (view == null || view == this) iterator.remove();
            }
        }
        extrasBound = false;
        geometryHidden.clear();
        geometryHiddenEdit = false;
        lastSignature = "";
        super.onDetachedFromWindow();
    }

    private void scheduleRefresh() {
        if (refreshPosted) return;
        refreshPosted = true;
        post(this);
    }

    private void ensurePreferencesBound() {
        if (preferences != null || isUserLocked(getContext())) return;
        try {
            preferences = getContext().getSharedPreferences(PREFERENCES, Context.MODE_PRIVATE);
            preferences.registerOnSharedPreferenceChangeListener(this);
        } catch (Throwable error) {
            preferences = null;
            return;
        }
        AccessPointsOrder.refreshHeaderPins(getContext());
    }

    @Override
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String key) {
        if (!SHORTCUTS_KEY.equals(key) && !PINNED_KEY.equals(key)) return;
        scheduleRefresh();
    }

    @Override
    public void run() {
        refreshPosted = false;
        if (!isAttachedToWindow()) return;
        AccessPointsOrder.refreshHeaderPins(getContext());
    }

    private void refreshPinnedState() {
        if (attaching) return;
        ViewGroup slots = parentSlots();
        if (slots == null) return;
        ensureHeaderIds();

        List<String> pinnedIds = isUserLocked(getContext())
                ? Collections.singletonList(LEGACY_PINNED_ID)
                : AccessPointsOrder.currentPinnedIds();
        List<String> available = new ArrayList<String>();
        for (String id : pinnedIds) {
            if (LEGACY_PINNED_ID.equals(id)) {
                if (ownsLegacyToggleSlot()) available.add(id);
                continue;
            }
            Object entry = AccessPointsOrder.currentEntry(id);
            if (entry == null) continue;
            if (!ensureExtraView(slots, id, entry)) continue;
            available.add(id);
        }

        Iterator<Map.Entry<String, View>> iterator = extraViews.entrySet().iterator();
        while (iterator.hasNext()) {
            Map.Entry<String, View> item = iterator.next();
            if (available.contains(item.getKey())) continue;
            slots.removeView(item.getValue());
            extraEntries.remove(item.getKey());
            iterator.remove();
        }

        applyNativeHeaderLabelState(available.contains(LEGACY_PINNED_ID));
        visiblePinnedHighToLow = available;
        geometryHidden.clear();
        geometryHiddenEdit = false;
        lastSignature = "";
        extrasBound = false;
        arrangeExtraViews(slots);
        bindExtraListeners(slots);
        applyVisibility(slots, findEditEntry(slots));
        requestLayout();
    }

    private boolean ensureExtraView(ViewGroup slots, String id, Object entry) {
        View existing = extraViews.get(id);
        if (existing != null && existing.getParent() != slots) {
            extraViews.remove(id);
            extraEntries.remove(id);
            existing = null;
        }
        if (existing != null && extraEntries.get(id) == entry) return true;
        if (existing != null) {
            slots.removeView(existing);
            extraViews.remove(id);
            extraEntries.remove(id);
        }

        AccessPointsBar bar = findAccessPointsBar(slots);
        if (bar == null) return false;
        View view;
        try {
            view = bar.compatCreatePinnedView(slots, entry);
        } catch (Throwable error) {
            return false;
        }
        if (view == null) return false;

        View voice = findVoiceSlot(slots);
        View headerReference = voice != null ? voice : this;
        applyHeaderBackground(view, headerReference.getBackground());
        float weight = 1.0f;
        if (voice != null && voice.getLayoutParams() instanceof LinearLayout.LayoutParams) {
            LinearLayout.LayoutParams voiceParams =
                    (LinearLayout.LayoutParams) voice.getLayoutParams();
            if (voiceParams.weight > 0) weight = voiceParams.weight;
        }
        view.setLayoutParams(
                new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.MATCH_PARENT, weight));
        view.setTag(headerReference.getTag());
        stripAccessPointBackground(view);
        applyNativeHeaderIconAlpha(view, headerReference);
        extraViews.put(id, view);
        extraEntries.put(id, entry);
        return true;
    }

    private void arrangeExtraViews(ViewGroup slots) {
        List<String> lowToHigh = new ArrayList<String>(visiblePinnedHighToLow);
        Collections.reverse(lowToHigh);
        boolean selfPinned = lowToHigh.contains(LEGACY_PINNED_ID);
        int split = selfPinned ? lowToHigh.indexOf(LEGACY_PINNED_ID) : lowToHigh.size();

        View edit = findEditEntry(slots);
        List<View> desired = new ArrayList<View>();
        if (edit != null) desired.add(edit);

        int selfIndex = slots.indexOfChild(this);
        for (int i = 0; i < selfIndex; i++) {
            View child = slots.getChildAt(i);
            if (child == edit || extraViews.containsValue(child)) continue;
            desired.add(child);
        }
        for (int i = 0; i < split; i++) {
            View view = extraViews.get(lowToHigh.get(i));
            if (view != null) desired.add(view);
        }
        desired.add(this);
        for (int i = split; i < lowToHigh.size(); i++) {
            String id = lowToHigh.get(i);
            if (LEGACY_PINNED_ID.equals(id)) continue;
            View view = extraViews.get(id);
            if (view != null) desired.add(view);
        }
        for (int i = selfIndex + 1; i < slots.getChildCount(); i++) {
            View child = slots.getChildAt(i);
            if (child == edit || extraViews.containsValue(child)) continue;
            desired.add(child);
        }

        boolean unchanged = desired.size() == slots.getChildCount();
        if (unchanged) {
            for (int i = 0; i < desired.size(); i++) {
                if (slots.getChildAt(i) != desired.get(i)) {
                    unchanged = false;
                    break;
                }
            }
        }
        if (unchanged) return;

        for (int i = 0; i < desired.size(); i++) {
            View target = desired.get(i);
            boolean managed = target == edit || extraViews.containsValue(target);
            if (!managed) continue;
            int at = slots.indexOfChild(target);
            if (at == i) continue;
            if (at >= 0) slots.removeView(target);
            slots.addView(target, i, target.getLayoutParams());
        }
    }

    private void bindExtraListeners(ViewGroup slots) {
        if (extrasBound || extraViews.isEmpty()) return;
        AccessPointsBar bar = findAccessPointsBar(slots);
        if (bar == null || !bar.compatHasSoftKeyViewListener()) return;
        for (View view : extraViews.values()) bar.compatBindPinnedView(view);
        extrasBound = true;
    }

    @Override
    public void setVisibility(int visibility) {
        if (selfSuppressed && visibility != View.GONE) visibility = View.GONE;
        super.setVisibility(visibility);
    }

    private void applySelfVisibility(boolean visible) {
        selfSuppressed = !visible;
        super.setVisibility(visible ? View.VISIBLE : View.GONE);
    }

    private void applyVisibility(ViewGroup slots, View edit) {
        boolean overlayVisible = isOverlayVisible(slots);
        boolean selfVisible = overlayVisible
                && ownsLegacyToggleSlot()
                && visiblePinnedHighToLow.contains(LEGACY_PINNED_ID)
                && !geometryHidden.contains(LEGACY_PINNED_ID);
        applySelfVisibility(selfVisible);
        for (String id : visiblePinnedHighToLow) {
            if (LEGACY_PINNED_ID.equals(id)) continue;
            View view = viewFor(id);
            if (view == null) continue;
            int visibility = overlayVisible && !geometryHidden.contains(id)
                    ? View.VISIBLE : View.GONE;
            if (view.getVisibility() != visibility) view.setVisibility(visibility);
        }
        if (edit != null) {
            int visibility = overlayVisible && !geometryHiddenEdit ? View.VISIBLE : View.GONE;
            if (edit.getVisibility() != visibility) edit.setVisibility(visibility);
        }
    }

    private View viewFor(String id) {
        if (LEGACY_PINNED_ID.equals(id)) return this;
        return extraViews.get(id);
    }

    private String buildSignature(ViewGroup slots, View edit) {
        StringBuilder builder = new StringBuilder();
        builder.append(slots.getWidth()).append('x').append(slots.getHeight()).append('|');
        builder.append(isOverlayVisible(slots)).append('|');
        builder.append(edit != null).append('|');
        ViewGroup headerInner = slots.getParent() instanceof ViewGroup
                ? (ViewGroup) slots.getParent() : null;
        for (int id : leftSlotIds) {
            View slot = headerInner == null || id == 0 ? null : headerInner.findViewById(id);
            builder.append(slot == null ? -1 : slot.getVisibility()).append(',');
        }
        View voice = findVoiceSlot(slots);
        builder.append(voice == null ? -1 : voice.getVisibility()).append('|');
        for (String id : visiblePinnedHighToLow) builder.append(id).append(',');
        return builder.toString();
    }

    private void syncPinnedHeaderStyles(ViewGroup slots) {
        if (extraViews.isEmpty()) return;
        View voice = findVoiceSlot(slots);
        View headerReference = voice != null ? voice : this;
        Object headerTag = headerReference.getTag();
        Drawable neighbour = headerReference.getBackground();
        boolean backgroundChanged = neighbour != syncedHeaderBackground;
        if (backgroundChanged) syncedHeaderBackground = neighbour;
        for (View view : extraViews.values()) {
            Object tag = view.getTag();
            if (headerTag == null ? tag != null : !headerTag.equals(tag)) {
                view.setTag(headerTag);
            }
            if (backgroundChanged) applyHeaderBackground(view, neighbour);
            applyNativeHeaderIconAlpha(view, headerReference);
        }
    }

    private void applyHeaderBackground(View view, Drawable background) {
        Drawable.ConstantState state =
                background == null ? null : background.getConstantState();
        if (state == null) {
            view.setBackground(background);
            return;
        }
        view.setBackground(state.newDrawable(getResources()).mutate());
    }

    private void applyNativeHeaderIconAlpha(View pinnedView, View headerReference) {
        View reference = findEntryIcon(headerReference);
        if (reference == null) return;
        View target = findEntryIcon(pinnedView);
        if (target == null) return;
        int alpha = iconAlpha(reference);
        if (alpha < 0) return;
        if (target instanceof ImageView) {
            ImageView image = (ImageView) target;
            image.setImageAlpha(alpha);
            target.setAlpha(1.0f);
        } else {
            target.setAlpha(alpha / 255.0f);
        }
    }

    private static int iconAlpha(View icon) {
        if (icon instanceof ImageView) {
            ImageView image = (ImageView) icon;
            return Math.round(image.getImageAlpha() * image.getAlpha());
        }
        return Math.round(icon.getAlpha() * 255.0f);
    }

    private int entryIconId() {
        if (entryIconId == 0) {
            entryIconId = getResources().getIdentifier(
                    "icon", "id", getContext().getPackageName());
        }
        return entryIconId;
    }

    private View findEntryIcon(View root) {
        int id = entryIconId();
        if (id != 0) {
            View icon = root.findViewById(id);
            if (icon != null) return icon;
        }
        return findTaggedIcon(root);
    }

    private static View findTaggedIcon(View view) {
        if (ICON_TAG.equals(view.getTag())) return view;
        if (!(view instanceof ViewGroup)) return null;
        ViewGroup group = (ViewGroup) view;
        for (int i = 0; i < group.getChildCount(); i++) {
            View icon = findTaggedIcon(group.getChildAt(i));
            if (icon != null) return icon;
        }
        return null;
    }

    private static void stripAccessPointBackground(View view) {
        if (!(view instanceof ViewGroup)) return;
        ViewGroup group = (ViewGroup) view;
        for (int i = group.getChildCount() - 1; i >= 0; i--) {
            View child = group.getChildAt(i);
            if (ACCESS_POINT_BACKGROUND_TAG.equals(child.getTag())) {
                group.removeViewAt(i);
            } else {
                stripAccessPointBackground(child);
            }
        }
    }

    @Override
    public boolean onPreDraw() {
        syncToolbarLabels();
        ensurePreferencesBound();
        ViewGroup slots = parentSlots();
        if (slots == null) return true;
        syncPinnedHeaderStyles(slots);
        View edit = findEditEntry(slots);
        if (!extrasBound) bindExtraListeners(slots);

        String signature = buildSignature(slots, edit);
        if (!signature.equals(lastSignature)) {
            lastSignature = signature;
            geometryHidden.clear();
            geometryHiddenEdit = false;
            applyVisibility(slots, edit);
            requestLayout();
            return false;
        }
        if (!isOverlayVisible(slots)) return true;
        if (resolveGeometry(slots, edit)) return true;
        applyVisibility(slots, edit);
        requestLayout();
        return false;
    }

    private boolean resolveGeometry(ViewGroup slots, View edit) {
        ViewGroup headerInner = slots.getParent() instanceof ViewGroup
                ? (ViewGroup) slots.getParent() : null;
        if (headerInner == null) return true;
        View voice = findVoiceSlot(slots);
        if (voice == null || voice.getVisibility() != View.VISIBLE) {
            boolean changed = false;
            for (String id : visiblePinnedHighToLow) {
                if (geometryHidden.contains(id)) continue;
                geometryHidden.add(id);
                changed = true;
            }
            if (edit != null && edit.getVisibility() == View.VISIBLE && !geometryHiddenEdit) {
                geometryHiddenEdit = true;
                changed = true;
            }
            return !changed;
        }

        int occupiedRight = 0;
        for (int id : leftSlotIds) {
            View slot = id == 0 ? null : headerInner.findViewById(id);
            if (slot != null && slot.getVisibility() == View.VISIBLE) {
                occupiedRight = Math.max(occupiedRight, descendantRect(headerInner, slot).right);
            }
        }

        View leftmost = null;
        int left = Integer.MAX_VALUE;
        int visiblePins = 0;
        String lowestVisiblePin = null;
        List<String> lowToHigh = new ArrayList<String>(visiblePinnedHighToLow);
        Collections.reverse(lowToHigh);
        for (String id : lowToHigh) {
            View view = viewFor(id);
            if (view == null || view.getVisibility() != View.VISIBLE) continue;
            visiblePins++;
            if (lowestVisiblePin == null) lowestVisiblePin = id;
            int slotLeft = descendantRect(headerInner, view).left;
            if (slotLeft < left) {
                left = slotLeft;
                leftmost = view;
            }
        }
        if (edit != null && edit.getVisibility() == View.VISIBLE) {
            int editLeft = descendantRect(headerInner, edit).left;
            if (editLeft < left) {
                left = editLeft;
                leftmost = edit;
            }
        }
        if (leftmost == null || left >= occupiedRight) return true;

        if (visiblePins >= 2 && lowestVisiblePin != null) {
            geometryHidden.add(lowestVisiblePin);
            return false;
        }
        if (edit != null && edit.getVisibility() == View.VISIBLE) {
            geometryHiddenEdit = true;
            geometryHidden.clear();
            return false;
        }
        if (lowestVisiblePin != null) {
            geometryHidden.add(lowestVisiblePin);
            return false;
        }
        return true;
    }

    private boolean isOverlayVisible(ViewGroup slots) {
        ViewGroup headerInner = slots.getParent() instanceof ViewGroup
                ? (ViewGroup) slots.getParent() : null;
        if (headerInner == null) return false;
        View overlay = overlaySlotId == 0 ? null : headerInner.findViewById(overlaySlotId);
        return overlay != null && overlay.getVisibility() == View.VISIBLE;
    }

    private ViewGroup parentSlots() {
        return getParent() instanceof ViewGroup ? (ViewGroup) getParent() : null;
    }

    private View findEditEntry(ViewGroup slots) {
        for (int i = 0; i < slots.getChildCount(); i++) {
            View child = slots.getChildAt(i);
            if (EDIT_ENTRY_TAG.equals(child.getTag())) return child;
        }
        return null;
    }

    private boolean ownsLegacyToggleSlot() {
        ensureHeaderIds();
        return legacyToggleSlotId != 0 && getId() == legacyToggleSlotId;
    }

    private void ensureHeaderIds() {
        if (headerIdsResolved) return;
        headerIdsResolved = true;
        String pkg = getContext().getPackageName();
        legacyToggleSlotId = getResources().getIdentifier(
                "key_pos_header_sc_tc_toggle", "id", pkg);
        voiceSlotId = getResources().getIdentifier(VOICE_SLOT_ID, "id", pkg);
        overlaySlotId = getResources().getIdentifier(ACCESS_POINTS_OVERLAY_ID, "id", pkg);
        for (int i = 0; i < LEFT_SLOT_IDS.length; i++) {
            leftSlotIds[i] = getResources().getIdentifier(LEFT_SLOT_IDS[i], "id", pkg);
        }
    }

    private View findVoiceSlot(ViewGroup slots) {
        return voiceSlotId == 0 ? null : slots.findViewById(voiceSlotId);
    }

    private AccessPointsBar findAccessPointsBar(ViewGroup slots) {
        if (!(slots.getParent() instanceof ViewGroup)) return null;
        ViewGroup headerInner = (ViewGroup) slots.getParent();
        for (int i = 0; i < headerInner.getChildCount(); i++) {
            View child = headerInner.getChildAt(i);
            if (child instanceof AccessPointsBar) return (AccessPointsBar) child;
        }
        return null;
    }

    private static Rect descendantRect(ViewGroup root, View descendant) {
        Rect rect = new Rect(0, 0, descendant.getWidth(), descendant.getHeight());
        root.offsetDescendantRectToMyCoords(descendant, rect);
        return rect;
    }
}
