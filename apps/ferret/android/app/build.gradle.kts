import java.util.Base64
import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// The release key, kept out of git in android/key.properties:
// storeFile, storePassword, keyAlias, keyPassword. Without it, release
// builds use the debug key, and scripts/package_android.sh refuses them.
val releaseKey = Properties().apply {
    val file = rootProject.file("key.properties")
    if (file.exists()) {
        file.inputStream().use { load(it) }
    }
}

// `flutter build appbundle --dart-define=FERRET_STORE=play` makes the
// Google Play build. Flutter hands dart-defines to Gradle base64-encoded.
val dartDefines = (project.findProperty("dart-defines") as String?)
    ?.split(",")
    ?.map { String(Base64.getDecoder().decode(it)) }
    .orEmpty()
val isPlayBuild = "FERRET_STORE=play" in dartDefines

android {
    namespace = "io.sofluffy.ferret"
    // flutter_local_notifications and androidx.core 1.19 need API 37 to compile against.
    compileSdk = 37
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
        isCoreLibraryDesugaringEnabled = true
    }

    defaultConfig {
        applicationId = "io.sofluffy.ferret"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        if (releaseKey.containsKey("storeFile")) {
            create("release") {
                storeFile = file(releaseKey.getProperty("storeFile"))
                storePassword = releaseKey.getProperty("storePassword")
                keyAlias = releaseKey.getProperty("keyAlias")
                keyPassword = releaseKey.getProperty("keyPassword")
            }
        }
    }

    // Release lint crashes inside camera_android_camerax's sources when
    // Gradle runs on JDK 17 (lint calls List.removeLast, a JDK 21 method),
    // which failed every release build. `./gradlew lint` still checks.
    lint {
        checkReleaseBuilds = false
    }

    if (isPlayBuild) {
        sourceSets.getByName("release").manifest.srcFile("src/play/AndroidManifest.xml")
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.findByName("release")
                ?: signingConfigs.getByName("debug")
        }
    }

    // `flutter build apk --android-project-arg=ferret-qa=true` makes the QA
    // build: io.sofluffy.ferret.qa installs next to the real app, so testing
    // a release build never overwrites the one a person uses.
    if (project.hasProperty("ferret-qa")) {
        defaultConfig.applicationIdSuffix = ".qa"
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.5")
    // AppCompat themes, which the fingerprint prompt needs on Android 9 and
    // below.
    implementation("androidx.appcompat:appcompat:1.7.1")
}

flutter {
    source = "../.."
}
