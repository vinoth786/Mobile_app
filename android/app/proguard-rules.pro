# Razorpay checkout calls into Java from its WebView.
-keepattributes *Annotation*,JavascriptInterface
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}
-keep class com.razorpay.** { *; }
-dontwarn com.razorpay.**
-dontwarn proguard.annotation.**

# Readable stack traces in Crashlytics.
-keepattributes SourceFile,LineNumberTable
