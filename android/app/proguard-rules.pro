# Flutter/embedding
-keep class io.flutter.embedding.** { *; }
-keep class io.flutter.plugins.** { *; }
-keep class io.flutter.plugin.** { *; }

# url_launcher (интенты)
-keep class io.flutter.plugins.urllauncher.** { *; }

# flutter_phone_direct_caller
-keep class com.freespiritlab.flutter_phone_direct_caller.** { *; }

# telephony (если используете тихую SMS)
-keep class com.shounakmulay.telephony.** { *; }
-keep class com.shounakmulay.telephony.sms.** { *; }
-keep class android.telephony.** { *; }

# permission_handler (рефлексия флагов)
-keep class com.baseflow.permissionhandler.** { *; }

# (опционально) path_provider, share_plus обычно без keep-правил, но на всякий случай:
-keep class io.flutter.plugins.pathprovider.** { *; }
-keep class dev.fluttercommunity.plus.share.** { *; }


