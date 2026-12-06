import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n.dart';
import '../storage/token_store.dart';

/// The language the user picked, or null to follow the device.
class AppLanguageController extends Notifier<String?> {
  static const _key = 'app.language';

  @override
  String? build() {
    final saved = ref.watch(sharedPreferencesProvider).getString(_key);
    return appLanguageCodes.contains(saved) ? saved : null;
  }

  Future<void> select(String? code) async {
    final prefs = ref.read(sharedPreferencesProvider);
    if (code == null) {
      await prefs.remove(_key);
    } else {
      await prefs.setString(_key, code);
    }
    state = code;
  }
}

final appLanguageProvider = NotifierProvider<AppLanguageController, String?>(
  AppLanguageController.new,
);

/// Language actually shown: the user's choice, else the first device language
/// LocalGo supports, else English (for travellers from other countries).
Locale resolveAppLocale(String? chosen, List<Locale> device) {
  if (chosen != null) return Locale(chosen);
  for (final l in device) {
    if (appLanguageCodes.contains(l.languageCode)) {
      return Locale(l.languageCode);
    }
  }
  return const Locale('en');
}

/// Each language named in itself.
const appLanguageNames = {
  'vi': 'Tiếng Việt',
  'en': 'English',
  'fr': 'Français',
  'es': 'Español',
  'ko': '한국어',
  'zh': '中文（简体）',
  'ja': '日本語',
};
