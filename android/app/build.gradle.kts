plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.islamic_app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
        isCoreLibraryDesugaringEnabled = true   // ← ده السطر اللي كان ناقص! أضيفيه هنا
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        applicationId = "com.example.islamic_app"
        minSdk = flutter.minSdkVersion   // لو كان أقل من 21، ممكن تغيريه لـ 21 يدويًا لو لزم الأمر
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    // ← أضيفي السطر ده في نهاية الملف (أو داخل dependencies block)
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.5")  // أحدث إصدار مستقر في 2026 (أو 2.1.4 لو عايزة)
}