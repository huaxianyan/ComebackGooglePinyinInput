package com.google.android.inputmethod.pinyin.modernsettings.compose

internal enum class SettingsNavigationDirection {
    None,
    Forward,
    Backward,
}

internal enum class SettingsRoute {
    Home,
    Input,
    ChineseInput,
    EnglishInput,
    Keyboard,
    KeyboardAppearance,
    ThemeCatalog,
    KeyboardKeys,
    KeyboardFeedback,
    Handwriting,
    Enhancements,
    FloatingKeyboard,
    Dictionary,
    Other,
    Transfer,
    RestoreSetup,
    About,
    Licenses,
    FuzzyPinyin,
    QuickBar,
    Clipboard,
}

/** Saveable, argument-free route stack for the fixed settings hierarchy. */
internal object SettingsRouteStack {
    const val initialPath: String = "Home"

    fun decode(path: String): List<SettingsRoute> {
        val routes = path.split('/').mapNotNull { name ->
            SettingsRoute.entries.firstOrNull { it.name == name }
        }
        return routes.ifEmpty { listOf(SettingsRoute.Home) }
    }

    fun current(path: String): SettingsRoute = decode(path).last()

    fun canPop(path: String): Boolean = decode(path).size > 1

    fun push(path: String, destination: SettingsRoute): String {
        require(destination != SettingsRoute.Home)
        val routes = decode(path)
        if (routes.last() == destination) return routes.joinToString("/") { it.name }
        return routes.joinToString("/") { it.name } + "/" + destination.name
    }

    fun pop(path: String): String {
        val routes = decode(path)
        return if (routes.size <= 1) routes.single().name
        else routes.dropLast(1).joinToString("/") { it.name }
    }

    fun direction(initialPath: String, targetPath: String): SettingsNavigationDirection {
        val initial = decode(initialPath)
        val target = decode(targetPath)
        return when {
            target.size > initial.size -> SettingsNavigationDirection.Forward
            target.size < initial.size -> SettingsNavigationDirection.Backward
            else -> SettingsNavigationDirection.None
        }
    }
}
