package com.google.android.inputmethod.pinyin.headerplatform;

import android.content.Context;
import android.graphics.Rect;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.FrameLayout;

import com.google.android.inputmethod.pinyin.FloatingKeyboardCompat;
import com.google.android.inputmethod.pinyin.InlineAutofillFeedbackCompat;

import java.util.ArrayList;
import java.util.List;

/** One pre-mounted Inline Autofill carousel inside native Header chrome. */
final class InlineAutofillRemoteContent implements HeaderRenderedContent,
        View.OnLayoutChangeListener, Runnable {
    private static final int RAIL_WIDTH_RES_ID = 0x7f0d0206;
    private static final int PREVIOUS_DESCRIPTION_RES_ID = 0x7f110200;
    private static final int NEXT_DESCRIPTION_RES_ID = 0x7f1101ff;

    private final FrameLayout root;
    private final HeaderVisualSlot candidateSlot;
    private final HeaderActionSlot previousSlot;
    private final HeaderActionSlot nextSlot;
    private final ArrayList<View> views = new ArrayList<View>();
    private final int railWidth;
    private final int leadingInset;
    private final int trailingInset;
    private int currentIndex;
    private boolean released;


    InlineAutofillRemoteContent(Context context, InlineAutofillRemotePayload payload,
            HeaderChromeFactory chromeFactory) {
        if (chromeFactory == null) throw new IllegalArgumentException("chrome factory is missing");
        root = new FrameLayout(context);
        root.setClipChildren(true);
        root.setClipToPadding(true);
        root.setSaveEnabled(false);
        int fallbackRailWidth = context.getResources().getDimensionPixelSize(
                RAIL_WIDTH_RES_ID);

        candidateSlot = chromeFactory.createCandidateChromeSlot();
        // Rails already define both outer boundaries; the Candidate slot's
        // trailing divider would be a duplicate separator beside the account.
        candidateSlot.getSeparator().setVisibility(View.GONE);
        previousSlot = chromeFactory.createActionChromeSlot(HeaderActionKind.PREVIOUS);
        nextSlot = chromeFactory.createActionChromeSlot(HeaderActionKind.NEXT);
        railWidth = nextSlot.getRailWidth() > 0
                ? nextSlot.getRailWidth() : fallbackRailWidth;
        leadingInset = previousSlot.getLeadingInset();
        trailingInset = nextSlot.getTrailingInset();
        root.addView(candidateSlot.getRoot(), contentParams(context, payload.getViews()));
        root.addView(previousSlot.getRoot(), railParams(Gravity.START, leadingInset));
        root.addView(nextSlot.getRoot(), railParams(Gravity.END, trailingInset));
        previousSlot.getRoot().setContentDescription(
                context.getText(PREVIOUS_DESCRIPTION_RES_ID));
        nextSlot.getRoot().setContentDescription(context.getText(NEXT_DESCRIPTION_RES_ID));
        previousSlot.getRoot().setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View view) {
                InlineAutofillFeedbackCompat.perform(view);
                showIndex(currentIndex - 1);
            }
        });
        nextSlot.getRoot().setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View view) {
                InlineAutofillFeedbackCompat.perform(view);
                showIndex(currentIndex + 1);
            }
        });
        mount(payload.getViews());
        root.addOnLayoutChangeListener(this);
        showIndex(0);
    }

    @Override public View getView() { return root; }

    @Override
    public void release() {
        if (released) return;
        released = true;
        root.removeCallbacks(this);
        root.removeOnLayoutChangeListener(this);
        for (View view : views) {
            view.setOnClickListener(null);
            view.setTranslationX(0.0f);
            view.setEnabled(true);
            view.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_AUTO);
        }
        candidateSlot.clear();
        previousSlot.clear();
        nextSlot.clear();
        views.clear();
        root.removeAllViews();
    }

    @Override
    public void onLayoutChange(View view, int left, int top, int right, int bottom,
            int oldLeft, int oldTop, int oldRight, int oldBottom) {
        updateSurfaceScale();
    }

    @Override public void run() { updateSurfaceScale(); }

    private void mount(List<View> source) {
        FrameLayout content = candidateSlot.getContentHost();
        for (View view : source) {
            ViewParent parent = view.getParent();
            if (parent instanceof ViewGroup) ((ViewGroup) parent).removeView(view);
            ViewGroup.LayoutParams old = view.getLayoutParams();
            int width = old != null && old.width > 0
                    ? old.width : ViewGroup.LayoutParams.MATCH_PARENT;
            int height = old != null && old.height > 0
                    ? old.height : ViewGroup.LayoutParams.MATCH_PARENT;
            FrameLayout.LayoutParams params = new FrameLayout.LayoutParams(
                    width, height, Gravity.CENTER);
            content.addView(view, params);
            views.add(view);
            // InlineContentView dispatches this callback after its embedded
            // remote Surface completes a click. Observing that completion does
            // not intercept or replace the Framework/Provider fill action.
            view.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View clicked) {
                    onRemoteSuggestionClick(clicked);
                }
            });
        }
    }

    private void onRemoteSuggestionClick(View view) {
        if (released || root.getVisibility() != View.VISIBLE
                || currentIndex < 0 || currentIndex >= views.size()
                || views.get(currentIndex) != view || !view.isEnabled()
                || view.getVisibility() != View.VISIBLE) return;
        InlineAutofillFeedbackCompat.perform(view);
    }

    private void showIndex(int index) {
        if (released || index < 0 || index >= views.size()) return;
        currentIndex = index;
        for (int i = 0; i < views.size(); i++) {
            View view = views.get(i);
            boolean current = i == currentIndex;
            view.setTranslationX(0.0f);
            view.setVisibility(current ? View.VISIBLE : View.INVISIBLE);
            view.setEnabled(current);
            view.setImportantForAccessibility(current
                    ? View.IMPORTANT_FOR_ACCESSIBILITY_AUTO
                    : View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
        }
        // Keep both rails mounted for every non-empty contribution. Stable
        // outer geometry prevents the remote Surface from shifting when a
        // bounded partial response later adds or removes suggestions.
        previousSlot.getRoot().setVisibility(View.VISIBLE);
        nextSlot.getRoot().setVisibility(View.VISIBLE);
        previousSlot.setEnabled(currentIndex > 0);
        nextSlot.setEnabled(currentIndex + 1 < views.size());
        root.post(this);
    }

    /**
     * The embedded Surface takes its position from the SurfaceView through the window transform
     * but is composited with its own pixel size, so on a scaled floating card it lands at the
     * transformed origin while keeping unscaled dimensions. Centre it inside the slot in screen
     * space on both axes: derive the card scale from the transformed origin of the root, then
     * convert the pixel delta back into view units. Docked windows come out at scale 1 with no
     * delta, so their layout is untouched.
     */
    private float currentCardScale() {
        Rect railRect = new Rect();
        View rail = previousSlot.getRoot();
        if (rail != null && rail.getWidth() > 0 && rail.getGlobalVisibleRect(railRect)
                && railRect.width() > 0) {
            return railRect.width() / (float) rail.getWidth();
        }
        return FloatingKeyboardCompat.currentCardScale(root.getContext());
    }

    private void updateSurfaceScale() {
        // InlineContentView forwards its own scale to the embedded Surface as a post-scale,
        // so the card transform is handed over instead of compensated with an offset.
        if (released || views.isEmpty()) return;
        float scale = currentCardScale();
        if (scale <= 0f) return;
        for (int index = 0; index < views.size(); index++) {
            View child = views.get(index);
            if (child.getPivotX() != 0f) child.setPivotX(0f);
            if (child.getPivotY() != 0f) child.setPivotY(0f);
            if (child.getScaleX() == scale) continue;
            child.setScaleX(scale);
            child.setScaleY(scale);
        }
    }

    /**
     * Lets the candidate slot span the whole row and leaves the alignment to the platform, the
     * way the docked chrome is laid out.
     */
    private FrameLayout.LayoutParams contentParams(Context context, List<View> remoteViews) {
        return new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT, Gravity.CENTER);
    }

    private FrameLayout.LayoutParams railParams(int gravity, int outerInset) {
        FrameLayout.LayoutParams params = new FrameLayout.LayoutParams(railWidth,
                ViewGroup.LayoutParams.MATCH_PARENT, gravity);
        if (gravity == Gravity.START) params.leftMargin = outerInset;
        else params.rightMargin = outerInset;
        return params;
    }
}
