plugins {
    id("com.android.library")
    id("org.jetbrains.kotlin.plugin.compose")
}

android {
    namespace = "com.google.android.inputmethod.pinyin.modernsettings.compose"
    compileSdk = 37
    // Android 17 ships its platform as a minor-versioned SDK, so the installed
    // directory is platforms/android-37.2 rather than android-37. Without the
    // minor AGP looks for a platform that does not exist.
    compileSdkMinor = 2

    defaultConfig {
        minSdk = 23
        consumerProguardFiles("consumer-rules.pro")
    }

    buildFeatures {
        compose = true
    }
}

dependencies {
    val composeBom = platform("androidx.compose:compose-bom:2026.06.01")
    implementation(composeBom)
    implementation("androidx.activity:activity-compose:1.13.0")
    // Public Expressive motion API, compatible with the pinned Compose 1.11 runtime.
    implementation("androidx.compose.material3:material3:1.5.0-alpha17")
    implementation("androidx.compose.material:material-icons-core")
    implementation("androidx.compose.animation:animation")
    implementation("androidx.compose.ui:ui")
    implementation("androidx.compose.ui:ui-tooling-preview")
    testImplementation("junit:junit:4.13.2")
    testImplementation("org.jetbrains.kotlin:kotlin-test-junit:2.2.10")
    testImplementation("org.json:json:20180813")
}
