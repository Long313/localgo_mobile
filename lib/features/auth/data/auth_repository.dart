import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/storage/token_store.dart';
import 'me.dart';
import 'social_sign_in.dart';

/// Auth endpoints (`/auth/*`, `/users/me`). Persists tokens on sign-in.
class AuthRepository {
  AuthRepository(this._api, this._tokens);

  final ApiClient _api;
  final TokenStore _tokens;

  Future<Me> register({
    required String email,
    required String password,
    required String displayName,
  }) => _signIn('/auth/register', {
    'email': email,
    'password': password,
    'displayName': displayName,
  });

  Future<Me> login({required String email, required String password}) =>
      _signIn('/auth/login', {'email': email, 'password': password});

  /// Google / Apple: the backend verifies the ID token and signs in (or up).
  Future<Me> socialLogin(SocialCredential credential) =>
      _signIn('/auth/social', credential.toJson());

  Future<Me> me() => _api.get('/users/me', decode: _me);

  /// Revokes the session server-side (best effort) and always clears locally.
  Future<void> logout() async {
    final refresh = _tokens.current?.refreshToken;
    try {
      if (refresh != null) {
        await _api.postNoContent(
          '/auth/logout',
          body: {'refreshToken': refresh},
          skipAuth: true,
        );
      }
    } finally {
      await _tokens.clear();
    }
  }

  /// Permanently deletes the account; [password] is required when it has one.
  Future<void> deleteAccount({String? password}) async {
    await _api.delete('/users/me', body: {'password': ?password});
    await _tokens.clear();
  }

  Future<Me> verifyEmail(String code) =>
      _api.post('/auth/email/verify', body: {'code': code}, decode: _me);

  Future<void> resendVerification() => _api.postNoContent('/auth/email/resend');

  Future<void> forgotPassword(String email) => _api.postNoContent(
    '/auth/password/forgot',
    body: {'email': email},
    skipAuth: true,
  );

  Future<void> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  }) => _api.postNoContent(
    '/auth/password/reset',
    body: {'email': email, 'code': code, 'newPassword': newPassword},
    skipAuth: true,
  );

  Future<Me> _signIn(String path, Map<String, Object?> body) async {
    final data = await _api.post(
      path,
      body: body,
      skipAuth: true,
      decode: (d) => d! as Map<String, dynamic>,
    );
    await _tokens.save(
      AuthTokens(
        accessToken: data['accessToken'] as String,
        refreshToken: data['refreshToken'] as String,
      ),
    );
    return Me.fromJson(data['user'] as Map<String, dynamic>);
  }

  static Me _me(Object? d) => Me.fromJson(d! as Map<String, dynamic>);
}

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepository(
    ref.watch(apiClientProvider),
    ref.watch(tokenStoreProvider),
  ),
);
