// android/app/build.gradle.kts
import java.util.Properties
import java.io.FileInputStream

plugins {
    id("com.android.application")
    kotlin("android")                      // <-- Necesario para kotlinOptions
    id("dev.flutter.flutter-gradle-plugin")// <-- Esto crea la extensión `flutter { }`
}

// (Opcional) firma para release (si ya tienes key.properties y .jks)
val keystoreProperties = Properties().apply {
    val f = rootProject.file("key.properties")
    if (f.exists()) load(FileInputStream(f))
}

android {
    namespace = "com.diad.aulasuni"   // <-- cámbialo
    compileSdk = 34

    defaultConfig {
        applicationId = "com.diad.aulasuni" // <-- cámbialo
        // Puedes usar el valor del plugin de Flutter o fijar uno manual:
        // minSdk = flutter.minSdkVersion
        minSdk = flutter.minSdkVersion
        targetSdk = 34
        versionCode = 1
        versionName = "1.0"
    }

    // Si usas NDK puedes dejar esta línea, pero NO es obligatoria:
    // ndkVersion = flutter.ndkVersion

    buildTypes {
        getByName("release") {
            // Para empezar, sin ofuscación:
            isMinifyEnabled = false
            isShrinkResources = false

            // Firma (opcional; si configuraste key.properties)
            if (rootProject.file("key.properties").exists()) {
                signingConfig = signingConfigs.create("release").apply {
                    val storeFileProp = keystoreProperties["storeFile"] as String?
                    if (storeFileProp != null) {
                        storeFile = file(storeFileProp)
                        storePassword = keystoreProperties["storePassword"] as String?
                        keyAlias = keystoreProperties["keyAlias"] as String?
                        keyPassword = keystoreProperties["keyPassword"] as String?
                    }
                }
            }
        }
    }

    // Java/Kotlin
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    kotlinOptions {
        jvmTarget = "17"                    // <-- aquí estaba tu error: faltaba el plugin kotlin
    }
}

// *** IMPORTANTE ***
// Este bloque lo provee el plugin `dev.flutter.flutter-gradle-plugin`.
// Si antes te marcaba "Unresolved reference: flutter", era porque faltaba el plugin.
flutter {
    source = "../.."
}

dependencies {
    // normalmento vacío para Flutter
}
