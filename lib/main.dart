import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app.dart';
import 'i18n/strings.g.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Restore previously selected locale (default: az)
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
