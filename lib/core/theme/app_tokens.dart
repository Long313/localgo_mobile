import 'package:flutter/material.dart';

/// Design tokens: the ONLY place raw colors / spacing / radius values live.
/// Widgets read colors from `Theme.of(context).colorScheme` and spacing/radius
/// from [AppSpacing] / [AppRadius] — never hard-code values in features.
abstract final class AppColors {
  // Brand — "biển & hoàng hôn": sea blue, sunset orange, lantern yellow.
  static const Color primary = Color(0xFF0A7EA4); // sea blue (4.6:1 on white)
  // Sunset orange — highlights, the "Go" of the wordmark, the backpack.
  static const Color secondary = Color(0xFFF26B3A);
  // Lantern yellow (Hội An) — accents, sunrise in the logo.
  static const Color sunrise = Color(0xFFF5B83D);
  static const Color sunLight = Color(0xFFFFF1CF); // the sun disc in the logo
  static const Color deepSea = Color(0xFF0B4F6C); // logo skyline, icon gradient
  static const Color rating = Color(0xFFFFB400); // star rating only

  // Neutrals (light) — warm sand instead of grey.
  static const Color background = Color(0xFFFBF8F3);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFF3EEE6); // skeletons, chips
  static const Color textPrimary = Color(0xFF1B2A33); // deep navy
  static const Color textSecondary = Color(0xFF5E6B73);
  static const Color border = Color(0xFFE7DFD3);

  // Neutrals (dark) — prepared for dark theme
  static const Color backgroundDark = Color(0xFF121212);
  static const Color surfaceDark = Color(0xFF1E1E1E);
  static const Color surfaceMutedDark = Color(0xFF2A2A2A);
  static const Color textPrimaryDark = Color(0xFFF2F2F0);
  static const Color textSecondaryDark = Color(0xFFA8A6A1);
  static const Color borderDark = Color(0xFF3A3A3A);

  // Semantic
  static const Color error = Color(0xFFD92D20);
  static const Color success = Color(0xFF12B76A);

  /// Label for paid/sponsored content. Must always be visually distinct from reviews.
  static const Color sponsored = Color(0xFF7A5AF8);
}

/// 4-pt spacing scale.
abstract final class AppSpacing {
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;

  /// Default horizontal padding for screen content.
  static const double screenPadding = lg;
}

abstract final class AppRadius {
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16; // cards, images
  static const double xl = 24; // bottom sheets
  static const double pill = 999; // chips, tags

  static const BorderRadius card = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius chip = BorderRadius.all(Radius.circular(pill));
}
