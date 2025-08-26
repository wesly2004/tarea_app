plugins {
    id("com.android.application")version "8.7.3" apply false
    id("kotlin-android")version "8.7.3" apply false
    id("dev.flutter.flutter-gradle-plugin")version "8.7.3" apply false
}

android {
    namespace = "com.example.medio_ambiente_app"
    compileSdk = 36

    defaultConfig {
        applicationId = "com.example.medio_ambiente_app"
        minSdk = 21
        targetSdk = 36
        versionCode = 1
        versionName = "1.0"
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = "11"
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
            isMinifyEnabled = false
            isShrinkResources = false
        }
    }
}

flutter {
    source = "../.."
}
