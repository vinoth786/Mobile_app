import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services") apply false
    id("com.google.firebase.crashlytics") apply false
    id("com.google.firebase.firebase-perf") apply false
}

fun loadProperties(path: String) =
    Properties().apply {
        val file = rootProject.file(path)
        if (file.exists()) file.inputStream().use { load(it) }
    }

// Both files are git-ignored. On CI, use the environment variables instead.
val signing = loadProperties("key.properties")
val secrets = loadProperties("secrets.properties")

fun secret(name: String): String = System.getenv(name) ?: secrets.getProperty(name) ?: ""

// The App Links host has one source of truth: the .env file that is also
// compiled into the Dart code.
fun webHost(environment: String): String =
    loadProperties("../.env.$environment").getProperty("WEB_HOST") ?: "localhost"

android {
    namespace = "com.travluv.app"
    // flutter_local_notifications and permission_handler need 37.
    compileSdk = 37
    ndkVersion = flutter.ndkVersion

    compileOptions {
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    buildFeatures {
        resValues = true
    }

    defaultConfig {
        applicationId = "com.travluv.app"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        testInstrumentationRunner = "pl.leancode.patrol.PatrolJUnitRunner"
    }

    flavorDimensions += "environment"
    productFlavors {
        create("development") {
            dimension = "environment"
            applicationIdSuffix = ".dev"
            resValue("string", "app_name", "TravLuv Dev")
            manifestPlaceholders["webHost"] = webHost("development")
            manifestPlaceholders["mapsApiKey"] = secret("MAPS_ANDROID_KEY_DEVELOPMENT")
        }
        create("staging") {
            dimension = "environment"
            applicationIdSuffix = ".staging"
            resValue("string", "app_name", "TravLuv Staging")
            manifestPlaceholders["webHost"] = webHost("staging")
            manifestPlaceholders["mapsApiKey"] = secret("MAPS_ANDROID_KEY_STAGING")
        }
        create("production") {
            dimension = "environment"
            resValue("string", "app_name", "TravLuv")
            manifestPlaceholders["webHost"] = webHost("production")
            manifestPlaceholders["mapsApiKey"] = secret("MAPS_ANDROID_KEY_PRODUCTION")
        }
    }

    signingConfigs {
        if (signing.containsKey("storeFile")) {
            create("release") {
                storeFile = rootProject.file(signing.getProperty("storeFile"))
                storePassword = signing.getProperty("storePassword")
                keyAlias = signing.getProperty("keyAlias")
                keyPassword = signing.getProperty("keyPassword")
            }
        }
    }

    buildTypes {
        release {
            // Without key.properties the release build stays unsigned. It must
            // never fall back to the public debug key.
            signingConfig = signingConfigs.findByName("release")
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro",
            )
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

dependencies {
    // Required by flutter_local_notifications.
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.5")
}

flutter {
    source = "../.."
}

// The Firebase plugins fail without their configuration, so they are applied
// once the first google-services.json has been added.
val hasFirebase =
    listOf("development", "staging", "production").any {
        file("src/$it/google-services.json").exists()
    }
if (hasFirebase) {
    apply(plugin = "com.google.gms.google-services")
    apply(plugin = "com.google.firebase.crashlytics")
    apply(plugin = "com.google.firebase.firebase-perf")
}
