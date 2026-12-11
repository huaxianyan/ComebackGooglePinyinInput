package com.google.android.inputmethod.pinyin.dictsafety;

/**
 * The user dictionaries the safety net watches. One entry per dictionary the keyboard keeps, so a
 * new language is added here and nowhere else.
 */
public enum DictionarySafetyKind {

    CHINESE("bdt", "user_dict_3_3", "dictionary-safety", "dictionary_safety", true),
    // The English user dictionary holds the words that are not pinyin, including the ones a backup
    // import writes there. agb owns it, and its container matches the Chinese file.
    ENGLISH_USER("agb", "user_dict_3_3_english", "dictionary-safety-en-user",
            "dictionary_safety_en_user", true),
    // Words the engine learns while typing English live in the personal dictionary instead, in a
    // container of its own.
    // agb lists user_dict_3_3_english, not this file, so only the bytes are compared here.
    ENGLISH("agb", "personal/Personal.en.dict", "dictionary-safety-en", "dictionary_safety_en",
            false);

    /** Engine factory class that owns this dictionary. */
    public final String engineFactoryClass;
    /** Dictionary file name inside the app's files directory. */
    public final String fileName;
    /** Private directory that holds this dictionary's snapshots. */
    public final String directoryName;
    /** Private preferences file that holds this dictionary's baseline. */
    public final String preferencesName;
    /** True when the engine factory lists the entries of {@link #fileName} itself. */
    public final boolean entryCounts;

    DictionarySafetyKind(String engineFactoryClass, String fileName, String directoryName,
            String preferencesName, boolean entryCounts) {
        this.engineFactoryClass = engineFactoryClass;
        this.fileName = fileName;
        this.directoryName = directoryName;
        this.preferencesName = preferencesName;
        this.entryCounts = entryCounts;
    }
}
