package com.google.android.inputmethod.pinyin.dictsafety;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.UnsupportedEncodingException;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * Reads an exported user dictionary backup.
 *
 * <p>The backup is UTF-16LE with a byte order mark and a leading {@code #} comment, then one entry
 * per line: phrase, weight, pinyin code, separated by tabs. The order is the engine's own, which is
 * why it is read here in exactly that order. Single characters are kept: the engine can hold them,
 * and only the synchronization protocol cannot express them.
 */
public final class DictionaryBackupText {
    public static final long MAX_BACKUP_BYTES = 64L * 1024L * 1024L;

    private DictionaryBackupText() {}

    /** One line of a backup file, with the weight it was exported with. */
    public static final class Entry {
        public final String phrase;
        public final String code;
        public final int count;

        Entry(String phrase, String code, int count) {
            this.phrase = phrase;
            this.code = code;
            this.count = count;
        }
    }

    /** Entries a backup describes, plus how many data rows the parser had to drop. */
    public static final class Parsed {
        public final List<Entry> entries;
        public final int skippedCount;

        Parsed(List<Entry> entries, int skippedCount) {
            this.entries = entries;
            this.skippedCount = skippedCount;
        }
    }

    public static byte[] readLimited(InputStream in) throws IOException {
        if (in == null) throw new IOException("backup cannot be opened");
        ByteArrayOutputStream bytes = new ByteArrayOutputStream();
        byte[] buffer = new byte[8192];
        long total = 0L;
        int count;
        while ((count = in.read(buffer)) != -1) {
            total += count;
            if (total > MAX_BACKUP_BYTES) {
                throw new IOException("backup exceeds " + MAX_BACKUP_BYTES + " bytes");
            }
            bytes.write(buffer, 0, count);
        }
        return bytes.toByteArray();
    }

    /** Parses the entries a backup describes, skipping anything that cannot be imported. */
    public static List<Entry> parse(byte[] backup) {
        return parseWithCounts(backup).entries;
    }

    /** Parses a backup and reports the data rows it dropped, so an import can say so. */
    public static Parsed parseWithCounts(byte[] backup) {
        List<Entry> entries = new ArrayList<Entry>();
        int skipped = 0;
        if (backup == null || backup.length == 0) return new Parsed(entries, skipped);
        String text;
        try {
            text = new String(backup, "UTF-16LE");
        } catch (UnsupportedEncodingException impossible) {
            return new Parsed(entries, skipped);
        }
        if (text.startsWith("\ufeff")) text = text.substring(1);
        Set<String> seen = new HashSet<String>();
        int index = 0;
        while (index < text.length()) {
            int end = text.indexOf('\n', index);
            if (end < 0) end = text.length();
            String line = text.substring(index, end).replace("\r", "");
            index = end + 1;
            if (line.isEmpty() || line.charAt(0) == '#') continue;
            String[] columns = line.split("\t");
            if (columns.length < 3) {
                skipped++;
                continue;
            }
            String phrase = columns[0].trim();
            String code = columns[2].trim();
            int count;
            try {
                count = Integer.parseInt(columns[1].trim());
            } catch (NumberFormatException unparsable) {
                skipped++;
                continue;
            }
            if (phrase.isEmpty() || code.isEmpty() || count <= 0) {
                skipped++;
                continue;
            }
            if (!seen.add(phrase + "\t" + code)) {
                skipped++;
                continue;
            }
            entries.add(new Entry(phrase, code, count));
        }
        return new Parsed(entries, skipped);
    }
}
