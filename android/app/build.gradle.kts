// android/app/build.gradle.kts

plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    // Flutter Gradle Plugin phải sau Android/Kotlin
    id("dev.flutter.flutter-gradle-plugin")
    // Google Services (Firebase)
    id("com.google.gms.google-services")
}

android {
    namespace = "com.example.sports_books"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    kotlinOptions {
        jvmTarget = "17"
    }

    defaultConfig {
        applicationId = "com.example.sports_books"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        debug {
            // Tắt shrink/minify ở debug để tránh lỗi "Removing unused resources..."
            isMinifyEnabled = false
            isShrinkResources = false
        }
        release {
            // Bạn có thể bật lại khi cần tối ưu size
            isMinifyEnabled = false
            isShrinkResources = false

            // Dùng debug keystore để chạy nhanh; khi phát hành hãy tạo signing riêng
            signingConfig = signingConfigs.getByName("debug")

            // Nếu bật minify/shrink, thêm proguard:
            // proguardFiles(
            //     getDefaultProguardFile("proguard-android-optimize.txt"),
            //     "proguard-rules.pro",
            // )
        }
    }
}

flutter {
    source = "../.."
}
