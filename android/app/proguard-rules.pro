# Prevent ML Kit text recognition classes from being removed
-keep class com.google.mlkit.vision.text.** { *; }
-dontwarn com.google.mlkit.vision.text.**

# Flutter and Plugin Support
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.embedding.** { *; }
