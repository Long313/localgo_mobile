import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/router/app_routes.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/storage/token_store.dart';
import '../data/auth_repository.dart';
import '../data/me.dart';
import '../data/social_sign_in.dart';

/// Session state for the whole app.
/// - `AsyncLoading`: restoring the session at startup.
/// - `AsyncData(null)`: signed out (browsing is still allowed).
/// - `AsyncData(me)`: signed in.
/// - `AsyncError`: could not restore (e.g. offline) — splash offers retry.
class AuthController extends AsyncNotifier<Me?> {
  AuthRepository get _repo => ref.read(authRepositoryProvider);

  @override
  Future<Me?> build() async {
    final tokens = ref.watch(tokenStoreProvider);
    // When the API client drops an expired session, sign out here too.
    final sub = tokens.changes.listen((t) {
      if (t == null && state.value != null) state = const AsyncData(null);
    });
    ref.onDispose(sub.cancel);

    final stored = await tokens.load();
    if (stored == null) return null;
    try {
      final me = await _repo.me();
      // The refresh may have failed while loading /users/me.
      return tokens.current == null ? null : me;
    } on ApiException catch (e) {
      // Dead session (revoked, suspended, deleted): sign out quietly.
      // Network errors propagate so the splash can offer a retry.
      if (e.statusCode == 401 || e.statusCode == 403) {
        await tokens.clear();
        return null;
      }
      rethrow;
    }
  }

  Future<void> login(String email, String password) async {
    state = AsyncData(await _repo.login(email: email, password: password));
  }

  Future<void> socialLogin(SocialCredential credential) async {
    state = AsyncData(await _repo.socialLogin(credential));
  }

  Future<void> register(String email, String password, String name) async {
    state = AsyncData(
      await _repo.register(email: email, password: password, displayName: name),
    );
  }

  Future<void> verifyEmail(String code) async {
    state = AsyncData(await _repo.verifyEmail(code));
  }

  /// Replaces the cached user after a profile update.
  void setMe(Me me) => state = AsyncData(me);

  Future<void> logout() async {
    await _repo.logout();
    state = const AsyncData(null);
  }

  Future<void> deleteAccount({String? password}) async {
    await _repo.deleteAccount(password: password);
    state = const AsyncData(null);
  }

  Future<void> retry() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(build);
  }
}

final authControllerProvider = AsyncNotifierProvider<AuthController, Me?>(
  AuthController.new,
);

/// Convenience: the signed-in user or null (also null while loading).
final currentUserProvider = Provider<Me?>(
  (ref) => ref.watch(authControllerProvider).value,
);

/// Where to land after sign-in / sign-up: verify the email first if needed.
String afterSignInRoute(WidgetRef ref) {
  final me = ref.read(currentUserProvider);
  if (me == null) return AppRoutes.login;
  return me.emailVerified ? AppRoutes.profile : AppRoutes.verifyEmail;
}
