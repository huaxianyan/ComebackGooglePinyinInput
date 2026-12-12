package com.google.android.inputmethod.pinyin.headerplatform;

import android.view.View;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/** API-neutral envelope around framework-owned remote Views; no presentation text is read. */
public final class InlineAutofillRemotePayload implements HeaderRendererPayload {
    private final List<View> views;
    private final Integer requestCandidateTextColor;

    public InlineAutofillRemotePayload(List<? extends View> source,
            Integer requestCandidateTextColor) {
        ArrayList<View> copy = new ArrayList<View>();
        if (source != null) {
            for (View view : source) if (view != null) copy.add(view);
        }
        if (copy.isEmpty()) {
            throw new IllegalArgumentException("remote views must not be empty");
        }
        views = Collections.unmodifiableList(copy);
        this.requestCandidateTextColor = requestCandidateTextColor;
    }

    public List<View> getViews() { return views; }
    public Integer getRequestCandidateTextColor() { return requestCandidateTextColor; }
}
