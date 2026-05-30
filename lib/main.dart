import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app.dart';
import 'firebase_options.dart';
import 'i18n/strings.g.dart';
import 'services/repel_timer_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Mobile Ads SDK
  await MobileAds.instance.initialize();

  // Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Timer / notification service
  await RepelTimerService.instance.init();

  // Restore locale (default: az)
  final prefs = await SharedPreferences.getInstance();
  final savedCode = prefs.getString('selected_locale');
  if (savedCode != null) {
    try {
      final locale = AppLocale.values.firstWhere(
        (l) => l.languageCode == savedCode,
        orElse: () => AppLocale.az,
      );
      LocaleSettings.setLocale(locale);
    } catch (_) {
      LocaleSettings.setLocale(AppLocale.az);
    }
  } else {
    LocaleSettings.setLocale(AppLocale.az);
  }

  runApp(
    TranslationProvider(
      child: const ProviderScope(
        child: RepelloApp(),
      ),
    ),
  );
}
