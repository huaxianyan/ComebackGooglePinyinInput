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

/** One pre-mounted, clipped Inline Autofill carousel inside native Header chrome. */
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
    private final Rect hostRect = new Rect();
    private final Rect childRect = new Rect();
    private final int railWidth;
    private final int leadingInset;
    private boolean hiddenForEdit;
    private final int trailingInset;
    private final HeaderRemoteSurfaceClipper clipper;
    private int currentIndex;
    private boolean released;


    InlineAutofillRemoteContent(Context context, InlineAutofillRemotePayload payload,
            HeaderChromeFactory chromeFactory) {
        if (chromeFactory == null) throw new IllegalArgumentException("chrome factory is missing");
        clipper = payload.getClipper();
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
        candidateSlot.getContentHost().addOnLayoutChangeListener(this);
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
        candidateSlot.getContentHost().removeOnLayoutChangeListener(this);
        for (View view : views) {
            view.removeOnLayoutChangeListener(this);
            clipper.applyClip(view, null);
            view.setOnClickListener(null);
            view.setTranslationX(0.0f);
            view.setTranslationY(0.0f);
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
        updateRemoteClip();
    }

    @Override public void run() { updateRemoteClip(); }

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
            view.addOnLayoutChangeListener(this);
            views.add(view);
            HeaderAudit.log("inline mount index=" + (views.size() - 1)
                    + " lp=" + width + "x" + height);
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
        Rect empty = new Rect(0, 0, 0, 0);
        for (int i = 0; i < views.size(); i++) {
            View view = views.get(i);
            boolean current = i == currentIndex;
            view.setTranslationX(0.0f);
            view.setVisibility(current ? View.VISIBLE : View.INVISIBLE);
            view.setEnabled(current);
            view.setImportantForAccessibility(current
                    ? View.IMPORTANT_FOR_ACCESSIBILITY_AUTO
                    : View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
            if (!current) clipper.applyClip(view, empty);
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

    private void centreRemote(View host, View child) {
        if (released || hiddenForEdit || host.getWidth() <= 0 || child.getWidth() <= 0) return;
        View rootView = child.getRootView();
        if (rootView == null || rootView == child) return;
        int viewSpaceLeft = child.getLeft() + host.getLeft();
        if (viewSpaceLeft <= 0) return;
        int[] childPoint = new int[2];
        int[] hostPoint = new int[2];
        int[] rootPoint = new int[2];
        child.getLocationOnScreen(childPoint);
        host.getLocationOnScreen(hostPoint);
        rootView.getLocationOnScreen(rootPoint);
        // Measure the card scale from the rail: it is a plain View that is always fully on
        // screen, so the ratio between its transformed width and its layout width is the
        // transform the card is drawn with, whatever the pivot or translation happens to be.
        Rect railRect = new Rect();
        View rail = previousSlot.getRoot();
        float scale;
        if (rail != null && rail.getWidth() > 0 && rail.getGlobalVisibleRect(railRect)
                && railRect.width() > 0) {
            scale = railRect.width() / (float) rail.getWidth();
        } else {
            float expand = (childPoint[0] - rootPoint[0]) / (float) viewSpaceLeft;
            if (expand <= 0f) return;
            scale = 1f / expand;
        }
        if (scale <= 0f) return;
        float wantedX = hostPoint[0] + (host.getWidth() * scale - child.getWidth()) / 2f;
        float wantedY = hostPoint[1] + (host.getHeight() * scale - child.getHeight()) / 2f;
        float currentX = childPoint[0] - child.getTranslationX() * scale;
        float currentY = childPoint[1] - child.getTranslationY() * scale;
        float translateX = (wantedX - currentX) / scale;
        float translateY = (wantedY - currentY) / scale;
        if (Math.abs(translateX - child.getTranslationX()) > 0.5f) {
            child.setTranslationX(translateX);
        }
        if (Math.abs(translateY - child.getTranslationY()) > 0.5f) {
            child.setTranslationY(translateY);
        }
        HeaderAudit.log("inline centre scale=" + scale
                + " host=" + hostPoint[0] + "," + hostPoint[1]
                + " child=" + childPoint[0] + "," + childPoint[1]
                + " wanted=" + wantedX + "," + wantedY
                + " translation=" + translateX + "," + translateY);
    }

    private void updateRemoteClip() {
        // Resizing happens through a render transform, which no embedded Surface can follow.
        // Hide the chip for the whole gesture and rebuild it at the final size afterwards
        // instead of chasing a moving target frame by frame.
        if (FloatingKeyboardCompat.isEditing()) {
            if (!hiddenForEdit) {
                hiddenForEdit = true;
                root.setVisibility(View.INVISIBLE);
                HeaderAudit.log("inline hidden for edit");
            }
            return;
        }
        if (hiddenForEdit) {
            hiddenForEdit = false;
            root.setVisibility(View.VISIBLE);
            HeaderAudit.log("inline shown after edit");
        }
        FrameLayout content = candidateSlot.getContentHost();
        if (released || views.isEmpty() || root.getVisibility() != View.VISIBLE
                || content.getWidth() <= 0 || content.getHeight() <= 0) return;
        for (int i = 0; i < views.size(); i++) {
            View child = views.get(i);
            if (i != currentIndex) {
                clipper.applyClip(child, new Rect(0, 0, 0, 0));
                continue;
            }
            // InlineContentView owns an embedded Surface whose reported screen
            // location can include Surface-layer transforms. Mixing
            // getLocationOnScreen() with a normal View global rect produced a
            // fictitious +126,+63 offset on Pixel landscape and clipped a
            // 496x97 child to 370x34. Convert the host-local bounds through the
            // actual View ancestry instead, matching Android's reference IME
            // clipping algorithm while constraining the visible horizontal window
            // strictly between the left and right carousel rails.
            centreRemote(content, child);
            View slotRoot = candidateSlot.getRoot();
            int contentLeftInRoot = slotRoot.getLeft() + content.getLeft();
            int safeLeftInRoot = leadingInset + railWidth;
            int safeRightInRoot = Math.max(safeLeftInRoot,
                    root.getWidth() - trailingInset - railWidth);
            int clipLeft = Math.max(0, Math.min(content.getWidth(),
                    safeLeftInRoot - contentLeftInRoot));
            int clipRight = Math.max(clipLeft, Math.min(content.getWidth(),
                    safeRightInRoot - contentLeftInRoot));
            hostRect.set(clipLeft, 0, clipRight, content.getHeight());
            childRect.set(hostRect);
            content.offsetRectIntoDescendantCoords(child, childRect);
            if (!childRect.intersect(0, 0, child.getWidth(), child.getHeight())) {
                childRect.set(0, 0, 0, 0);
            }
            HeaderAudit.log("inline layout index=" + i
                    + "/" + views.size()
                    + " root=" + root.getWidth() + "x" + root.getHeight()
                    + " host=" + content.getWidth() + "x" + content.getHeight()
                    + " safe=" + clipLeft + ".." + clipRight
                    + " child=" + child.getWidth() + "x" + child.getHeight()
                    + " local=" + child.getLeft() + "," + child.getTop()
                    + " clip=" + childRect.left + "," + childRect.top + ","
                    + childRect.right + "," + childRect.bottom);
            clipper.applyClip(child, new Rect(childRect));
        }
    }

    /**
     * Lets the candidate slot span the whole row and leaves the alignment to the platform, the
     * way the docked chrome is laid out. Sizing the slot to the chip and centring it here put
     * the content a few dozen pixels to the right of where the same chip lands when docked.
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
