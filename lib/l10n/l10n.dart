import 'package:flutter/widgets.dart';

import 'app_localizations.dart';

export 'app_localizations.dart';

/// Languages offered in the app (Vietnamese is the source language).
const appLanguageCodes = ['vi', 'en', 'fr', 'es', 'ko', 'zh', 'ja'];

AppLocalizations _current = lookupAppLocalizations(const Locale('vi'));

/// Strings of the language the app currently shows. Usable outside widgets
/// (error messages, formatters); the app root rebuilds every screen when the
/// language changes, so widgets reading it always show the current language.
AppLocalizations get l10n => _current;

/// Called by the app root whenever the effective locale changes.
void setL10nLocale(Locale locale) {
  _current = lookupAppLocalizations(locale);
}
