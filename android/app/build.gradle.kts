import java.util.Properties

plugins {
    id("com.android.application")
    id("dev.flutter.flutter-gradle-plugin")
}

val localProperties = Properties().apply {
    val localPropertiesFile = rootProject.file("local.properties")
    if (localPropertiesFile.exists()) {
        localPropertiesFile.inputStream().use { load(it) }
    }
}

val flutterVersionCode = localProperties.getProperty("flutter.versionCode")?.toIntOrNull() ?: 1
val flutterVersionName = localProperties.getProperty("flutter.versionName") ?: "1.0"

android {
    namespace = "com.topon.flutter.demo"
    compileSdk = 35
    ndkVersion = "28.2.13676358"

    defaultConfig {
        applicationId = "com.topon.flutter.demo"
        minSdk = 24
        targetSdk = 35
        versionCode = flutterVersionCode
        versionName = flutterVersionName
        multiDexEnabled = true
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
    // TU Core
    api("com.anythink.sdk:core-tpn:6.5.38.2")
    api("com.anythink.sdk:nativead-tpn:6.5.38.2")
    api("com.anythink.sdk:banner-tpn:6.5.38.2")
    api("com.anythink.sdk:interstitial-tpn:6.5.38.2")
    api("com.anythink.sdk:rewardedvideo-tpn:6.5.38.2")
    api("com.anythink.sdk:splash-tpn:6.5.38.2")

    // AndroidX
    api("androidx.appcompat:appcompat:1.6.1")
    api("androidx.browser:browser:1.4.0")

    // Pangle
    api("com.anythink.sdk:adapter-tpn-pangle:6.5.38.1")
    api("com.pangle.global:pag-sdk:7.6.0.5")
    api("com.google.android.gms:play-services-ads-identifier:18.2.0")

    // Facebook
    api("com.anythink.sdk:adapter-tpn-facebook:6.5.38.1")
    api("com.facebook.android:audience-network-sdk:6.20.0")

    // AdMob
    api("com.anythink.sdk:adapter-tpn-admob:6.5.38.2")
    api("com.google.android.gms:play-services-ads:24.9.0")

    // AppLovin
    api("com.anythink.sdk:adapter-tpn-applovin:6.5.38.1")
    api("com.applovin:applovin-sdk:13.5.0")

    // Mintegral
    api("com.anythink.sdk:adapter-tpn-mintegral:6.5.38.1")
    api("com.mbridge.msdk.oversea:mbridge_android_sdk:17.0.21")

    // TU Adx
    api("com.anythink.sdk:adapter-tpn-sdm:6.5.38.1")
    api("com.smartdigimkttech.sdk:smartdigimkttech-sdk:6.5.48")

    // Tramini (debug / mediation inspector)
    api("com.anythink.sdk:tramini-plugin-tpn:6.5.38")
}
