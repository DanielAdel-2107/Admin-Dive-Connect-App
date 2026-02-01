import 'package:dive_admin/app/my_app.dart';
import 'package:dive_admin/core/di/dependancy_injection.dart';
import 'package:dive_admin/core/notifications/fcm_notification.dart';
import 'package:dive_admin/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:package_info_plus/package_info_plus.dart';

Future<void> clearOldCacheIfNeeded() async {
  final prefs = await SharedPreferences.getInstance();
  final packageInfo = await PackageInfo.fromPlatform();
  final currentVersion = packageInfo.buildNumber;

  final savedVersion = prefs.getString('last_version');

  if (savedVersion != currentVersion) {
    // التطبيق تم تحديثه
    await DefaultCacheManager().emptyCache(); // مسح الكاش
    await prefs.setString(
        'last_version', currentVersion); // تحديث النسخة المخزنة
    debugPrint("✅ Old cache cleared due to app update.");
  }
}

Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print("Handling a background message: ${message.messageId}");
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  initializeDateFormatting('en');
  await Supabase.initialize(
    url: 'https://diougywgfmfzlzybczbh.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImRpb3VneXdnZm1memx6eWJjemJoIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjQwNTgwMTcsImV4cCI6MjA3OTYzNDAxN30.l6M3BY7UgNzU4LrcgZIoTu6Vzc_Wkn-1yV96OoGfTwg',
  );

  await setupDI();
  await clearOldCacheIfNeeded();
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  await getIt<NotificationsHelper>().initNotifications();
  getIt<NotificationsHelper>().setupFirebaseMessaging();
  runApp(MyApp());
}
