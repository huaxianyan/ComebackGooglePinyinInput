package com.google.android.inputmethod.pinyin;

import com.google.android.apps.inputmethod.libs.framework.core.KeyData;
import com.google.android.apps.inputmethod.libs.hmm.T9KeyMapping;

public final class TPlusKeyMapping {
    private static final String[] LETTER_GROUPS = {
        "abc", "def", "ghi", "jkl", "mno", "pqrs", "tuv", "wxyz"
    };

    private TPlusKeyMapping() {
    }

    private static String getLetters(Object value) {
        if (!(value instanceof String)) return null;
        String letters = (String) value;
        int length = letters.length();
        if (length == 0 || length > 2) return null;
        boolean upper = letters.charAt(0) >= 'A' && letters.charAt(0) <= 'Z';
        for (int i = 0; i < length; i++) {
            char ch = letters.charAt(i);
            boolean isUpper = ch >= 'A' && ch <= 'Z';
            boolean isLower = ch >= 'a' && ch <= 'z';
            if (!isUpper && !isLower) return null;
            if (isUpper != upper) return null;
        }
        return letters;
    }

    public static boolean containsKey(Object value) {
        return getLetters(value) != null;
    }

    public static KeyData[] mapKeyData(Object value) {
        String letters = getLetters(value);
        if (letters == null) return null;
        boolean upper = letters.charAt(0) >= 'A' && letters.charAt(0) <= 'Z';
        KeyData[][] table = upper
                ? T9KeyMapping.KEY_DATA_2_9_UPPER_CASE
                : T9KeyMapping.KEY_DATA_2_9;
        KeyData[] mapped = new KeyData[letters.length()];
        for (int i = 0; i < letters.length(); i++) {
            char ch = letters.charAt(i);
            if (ch >= 'A' && ch <= 'Z') ch = (char) (ch + ('a' - 'A'));
            for (int row = 0; row < LETTER_GROUPS.length; row++) {
                int column = LETTER_GROUPS[row].indexOf(ch);
                if (column >= 0) {
                    mapped[i] = table[row][column];
                    break;
                }
            }
        }
        return mapped;
    }

    public static float[] mapScores(Object value) {
        String letters = getLetters(value);
        if (letters == null) return null;
        return new float[letters.length()];
    }
}
