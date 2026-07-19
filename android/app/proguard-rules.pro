# Flutter
-keep class io.flutter.** { *; }
-keep class com.bembabot.** { *; }
-keep class io.flutter.plugins.** { *; }

# Supabase
-keep class com.supabase.** { *; }
-keep class org.postgresql.** { *; }

# Play Core (needed by Flutter deferred components)
-dontwarn com.google.android.play.core.**
-keep class com.google.android.play.core.** { *; }

# Keep serialization
-keepattributes Signature
-keepattributes *Annotation*
-keep class * extends java.util.List
