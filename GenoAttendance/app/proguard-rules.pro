# Keep WebView JavaScript interface methods
-keepclassmembers class com.geno.attendance.MainActivity$AndroidBridge {
    @android.webkit.JavascriptInterface <methods>;
}

# Keep all classes annotated with @JavascriptInterface
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}

# Keep FileProvider
-keep class androidx.core.content.FileProvider { *; }

# Prevent stripping WebView-related classes
-keep class android.webkit.** { *; }
