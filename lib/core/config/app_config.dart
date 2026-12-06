import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Build-time configuration passed with `--dart-define` (never commit secrets).
///
///   flutter run --dart-define=API_BASE_URL=https://api.example.com/api/v1
class AppConfig {
  const AppConfig({
    required this.apiBaseUrl,
    this.mapTileUrl = defaultTileUrl,
    this.mapAttribution = defaultAttribution,
    this.googleServerClientId = '',
    this.googleIosClientId = '',
    this.appleSignIn = false,
  });

  /// OAuth web client id (Google Cloud): enables "Tiếp tục với Google".
  final String googleServerClientId;

  /// iOS OAuth client id (also needs the URL scheme in Info.plist).
  final String googleIosClientId;

  /// Needs the "Sign in with Apple" capability in Xcode (iOS only).
  final bool appleSignIn;

  /// OpenStreetMap standard tiles: fine for development; production must use
  /// a tile provider with an API key (OSM tile usage policy).
  static const defaultTileUrl =
      'https://tile.openstreetmap.org/{z}/{x}/{y}.png';
  static const defaultAttribution = '© OpenStreetMap contributors';

  /// Google Cloud project "LocalGo" → OAuth client "LocalGo Web".
  static const googleWebClientId =
      '336942144408-s9kh1eu17ksgghfiqmkk40qqs9r8pgrg.apps.googleusercontent.com';

  /// → OAuth client "LocalGo iOS" (also `GIDClientID` + URL scheme in Info.plist).
  static const googleIosDefaultClientId =
      '336942144408-98619q2q6q3na43bre31mjgqmcl2q7s0.apps.googleusercontent.com';

  /// Base URL including the API version prefix, e.g. `http://localhost:3000/api/v1`.
  final String apiBaseUrl;

  /// Raster tile URL template with {z}/{x}/{y} (`--dart-define=MAP_TILE_URL=`).
  final String mapTileUrl;
  final String mapAttribution;

  factory AppConfig.fromEnvironment() {
    const tiles = String.fromEnvironment(
      'MAP_TILE_URL',
      defaultValue: defaultTileUrl,
    );
    const attribution = String.fromEnvironment(
      'MAP_ATTRIBUTION',
      defaultValue: defaultAttribution,
    );
    const fromDefine = String.fromEnvironment('API_BASE_URL');
    // OAuth client ids are public (they ship inside the app); the Web client of
    // the "LocalGo" Google Cloud project is the default.
    const google = String.fromEnvironment(
      'GOOGLE_SERVER_CLIENT_ID',
      defaultValue: googleWebClientId,
    );
    const googleIos = String.fromEnvironment(
      'GOOGLE_IOS_CLIENT_ID',
      defaultValue: googleIosDefaultClientId,
    );
    // Runner.entitlements enables the capability; off only with APPLE_SIGN_IN=false.
    const apple = bool.fromEnvironment('APPLE_SIGN_IN', defaultValue: true);
    // Passwords and tokens must never travel unencrypted in a shipped app.
    if (kReleaseMode && !fromDefine.startsWith('https://')) {
      throw StateError(
        'Release builds need --dart-define=API_BASE_URL=https://…',
      );
    }
    if (fromDefine.isNotEmpty) {
      return const AppConfig(
        apiBaseUrl: fromDefine,
        mapTileUrl: tiles,
        mapAttribution: attribution,
        googleServerClientId: google,
        googleIosClientId: googleIos,
        appleSignIn: apple,
      );
    }
    // Dev default: Android emulator reaches the host machine via 10.0.2.2.
    final host = defaultTargetPlatform == TargetPlatform.android
        ? '10.0.2.2'
        : 'localhost';
    return AppConfig(
      apiBaseUrl: 'http://$host:3000/api/v1',
      mapTileUrl: tiles,
      mapAttribution: attribution,
      googleServerClientId: google,
      googleIosClientId: googleIos,
      appleSignIn: apple,
    );
  }
}

final appConfigProvider = Provider<AppConfig>(
  (ref) => AppConfig.fromEnvironment(),
);
