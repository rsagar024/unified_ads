group = "dev.arovyx.plugin.unifiedads.admob"
version = "1.0-SNAPSHOT"

buildscript {
    val kotlinVersion = "2.3.20"
    repositories {
        google()
        mavenCentral()
    }

    dependencies {
        // Keep at or below the AGP version of consuming apps: a newer one here
        // fails their build with a ClassCastException.
        classpath("com.android.tools.build:gradle:9.0.1")
        classpath("org.jetbrains.kotlin:kotlin-gradle-plugin:$kotlinVersion")
    }
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

plugins {
    id("com.android.library")
}

android {
    namespace = "dev.arovyx.plugin.unifiedads.admob"

    compileSdk = 36

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    sourceSets {
        getByName("main") {
            java.srcDirs("src/main/kotlin")
        }
        getByName("test") {
            java.srcDirs("src/test/kotlin")
        }
    }

    defaultConfig {
        // GMA Next-Gen and UMP require minSdk 24 (see SDK_STATUS.md).
        minSdk = 24
        consumerProguardFiles("consumer-rules.pro")
    }

    // Libraries have no targetSdk of their own (AGP 9); these set it for
    // lint and instrumented tests only. The app's targetSdk is what ships.
    lint {
        targetSdk = 36
    }

    testOptions {
        targetSdk = 36
        unitTests.all {
            it.testLogging {
                events("passed", "skipped", "failed")
            }
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

dependencies {
    // The ONLY place the AdMob SDK is declared: apps that do not depend on
    // unified_ads_admob never resolve it (see ARCHITECTURE.md §4.1).
    implementation("com.google.android.libraries.ads.mobile.sdk:ads-mobile-sdk:1.7.0")
    implementation("com.google.android.ump:user-messaging-platform:4.0.0")
    // Required by the Pigeon-generated suspend host API.
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-android:1.11.0")

    testImplementation("org.jetbrains.kotlin:kotlin-test-junit")
    testImplementation("junit:junit:4.13.2")
}
