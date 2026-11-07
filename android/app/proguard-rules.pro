# Flutter engine references Play Core for deferred components; the app doesn't use them.
-dontwarn com.google.android.play.core.**

# Keep line numbers so crash reports stay readable after obfuscation.
-keepattributes SourceFile,LineNumberTable
-renamesourcefileattribute SourceFile
