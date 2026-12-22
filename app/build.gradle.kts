plugins { id("com.android.application") }
android {
    namespace = "app.buildapps.tiny"
    compileSdk = 36
    defaultConfig {
        applicationId = "app.buildapps.tiny"
        minSdk = 21
        targetSdk = 36
        versionCode = 7
        versionName = "1.2.3"
    }
    buildTypes { release { isMinifyEnabled = false } }
}
