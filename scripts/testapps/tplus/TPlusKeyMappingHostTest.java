package com.google.android.inputmethod.pinyin;

import com.google.android.apps.inputmethod.libs.framework.core.KeyData;
import com.google.android.apps.inputmethod.libs.hmm.T9KeyMapping;

public final class TPlusKeyMappingHostTest {
    private static final String[] GROUPS = {
        "abc", "def", "ghi", "jkl", "mno", "pqrs", "tuv", "wxyz"
    };
    private static final String[] PAIRS = {
        "qw", "er", "ty", "ui", "op", "as", "df", "gh", "jk", "zx", "cv", "bn"
    };

    private static void check(boolean condition, String message) {
        if (!condition) throw new AssertionError(message);
    }

    private static KeyData[][] buildTable(String name) {
        KeyData[][] table = new KeyData[GROUPS.length][];
        for (int row = 0; row < GROUPS.length; row++) {
            table[row] = new KeyData[GROUPS[row].length()];
            for (int column = 0; column < table[row].length; column++) {
                table[row][column] = new KeyData(name + row + ":" + column);
            }
        }
        return table;
    }

    private static KeyData expected(KeyData[][] table, char ch) {
        char lower = (char) (ch >= 'A' && ch <= 'Z' ? ch + ('a' - 'A') : ch);
        for (int row = 0; row < GROUPS.length; row++) {
            int column = GROUPS[row].indexOf(lower);
            if (column >= 0) return table[row][column];
        }
        throw new AssertionError("No table entry for " + ch);
    }

    private static void checkMapping(String input, KeyData[][] table) {
        KeyData[] mapped = TPlusKeyMapping.mapKeyData(input);
        check(mapped != null && mapped.length == input.length(),
                "should map " + input);
        for (int i = 0; i < input.length(); i++) {
            check(mapped[i] == expected(table, input.charAt(i)),
                    "wrong key for " + input.charAt(i) + " in " + input);
        }
        float[] scores = TPlusKeyMapping.mapScores(input);
        check(scores != null && scores.length == input.length(),
                "scores length for " + input);
        for (float score : scores) {
            check(score == 0.0f, "scores start at zero for " + input);
        }
    }

    public static void main(String[] args) {
        T9KeyMapping.KEY_DATA_2_9 = buildTable("lower");
        T9KeyMapping.KEY_DATA_2_9_UPPER_CASE = buildTable("upper");

        for (char ch = 'a'; ch <= 'z'; ch++) {
            String lower = String.valueOf(ch);
            String upper = String.valueOf((char) (ch - 'a' + 'A'));
            check(TPlusKeyMapping.containsKey(lower), "lower " + lower);
            check(TPlusKeyMapping.containsKey(upper), "upper " + upper);
            checkMapping(lower, T9KeyMapping.KEY_DATA_2_9);
            checkMapping(upper, T9KeyMapping.KEY_DATA_2_9_UPPER_CASE);
        }
        for (String pair : PAIRS) {
            check(TPlusKeyMapping.containsKey(pair), "pair " + pair);
            check(TPlusKeyMapping.containsKey(pair.toUpperCase()),
                    "upper pair " + pair);
            checkMapping(pair, T9KeyMapping.KEY_DATA_2_9);
            checkMapping(pair.toUpperCase(), T9KeyMapping.KEY_DATA_2_9_UPPER_CASE);
        }

        for (Object invalid : new Object[] {
                null, "", "abc", "1", "q1", "qW", "Qw", "q w", "  ", "\u00e9", "qqq"
        }) {
            check(!TPlusKeyMapping.containsKey(invalid),
                    "should reject " + invalid);
            check(TPlusKeyMapping.mapKeyData(invalid) == null,
                    "invalid key data should be null");
            check(TPlusKeyMapping.mapScores(invalid) == null,
                    "invalid scores should be null");
        }
        check(!TPlusKeyMapping.containsKey(Integer.valueOf(7)),
                "non-string values should be rejected");

        System.out.println("Double Pinyin key mapping host tests passed");
    }
}
