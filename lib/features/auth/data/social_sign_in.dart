import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../../../core/config/app_config.dart';

/// What the backend needs from Google / Apple (`POST /auth/social`).
class SocialCredential {
  const SocialCredential({
    required this.provider,
    required this.idToken,
    this.displayName,
  });

  /// `google` or `apple`.
  final String provider;
  final String idToken;

  /// Apple shares the user's name only on the very first sign-in.
  final String? displayName;

  Map<String, Object?> toJson() => {
    'provider': provider,
    'idToken': idToken,
    if (displayName != null && displayName!.trim().length >= 2)
      'displayName': displayName!.trim(),
  };
}

/// Thin wrapper over the platform SDKs. Returns null when the user cancels.
/// The backend verifies the ID token; nothing here is trusted.
class SocialSignIn {
  SocialSignIn(this._config);

  final AppConfig _config;
  Future<void>? _googleReady;

  /// Google needs the web client id (`GOOGLE_SERVER_CLIENT_ID`).
  bool get googleEnabled => _config.googleServerClientId.isNotEmpty;

  /// Sign in with Apple is offered on iOS only (Android would need a web flow).
  bool get appleEnabled =>
      _config.appleSignIn && defaultTargetPlatform == TargetPlatform.iOS;

  Future<SocialCredential?> google() async {
    final google = GoogleSignIn.instance;
    await (_googleReady ??= google.initialize(
      clientId: _config.googleIosClientId.isEmpty
          ? null
          : _config.googleIosClientId,
      serverClientId: _config.googleServerClientId,
    ));
    try {
      final account = await google.authenticate();
      final token = account.authentication.idToken;
      if (token == null) return null;
      return SocialCredential(
        provider: 'google',
        idToken: token,
        displayName: account.displayName,
      );
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled ||
          e.code == GoogleSignInExceptionCode.interrupted) {
        return null;
      }
      rethrow;
    }
  }

  Future<SocialCredential?> apple() async {
    try {
      final c = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );
      final token = c.identityToken;
      if (token == null) return null;
      final name = [
        c.familyName,
        c.givenName,
      ].whereType<String>().join(' ').trim();
      return SocialCredential(
        provider: 'apple',
        idToken: token,
        displayName: name.isEmpty ? null : name,
      );
    } on SignInWithAppleAuthorizationException catch (e) {
      if (e.code == AuthorizationErrorCode.canceled) return null;
      rethrow;
    }
  }
}

final socialSignInProvider = Provider<SocialSignIn>(
  (ref) => SocialSignIn(ref.watch(appConfigProvider)),
);
