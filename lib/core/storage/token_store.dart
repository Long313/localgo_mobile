import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthTokens {
  const AuthTokens({required this.accessToken, required this.refreshToken});

  final String accessToken;
  final String refreshToken;
}

/// Persists the session tokens in the platform keystore (Keychain / Keystore)
/// and keeps them in memory for fast access by the API client.
///
/// Emits on [changes] whenever tokens are saved or cleared, so the auth state
/// can react when the API client drops an expired session.
class TokenStore {
  TokenStore(this._storage);

  static const _accessKey = 'auth.accessToken';
  static const _refreshKey = 'auth.refreshToken';
  static const _installedFlag = 'app.installed';

  final FlutterSecureStorage _storage;
  final _changes = StreamController<AuthTokens?>.broadcast();
  AuthTokens? _cached;
  bool _loaded = false;

  Stream<AuthTokens?> get changes => _changes.stream;
  AuthTokens? get current => _cached;

  /// iOS keeps Keychain items after an app is uninstalled. On the first run
  /// of a fresh install, wipe any leftover tokens from a previous install.
  Future<void> clearIfFreshInstall(SharedPreferences prefs) async {
    if (prefs.getBool(_installedFlag) ?? false) return;
    await _storage.deleteAll();
    await prefs.setBool(_installedFlag, true);
  }

  Future<AuthTokens?> load() async {
    if (_loaded) return _cached;
    final access = await _storage.read(key: _accessKey);
    final refresh = await _storage.read(key: _refreshKey);
    _cached = access != null && refresh != null
        ? AuthTokens(accessToken: access, refreshToken: refresh)
        : null;
    _loaded = true;
    return _cached;
  }

  Future<void> save(AuthTokens tokens) async {
    _cached = tokens;
    _loaded = true;
    await _storage.write(key: _accessKey, value: tokens.accessToken);
    await _storage.write(key: _refreshKey, value: tokens.refreshToken);
    _changes.add(tokens);
  }

  Future<void> clear() async {
    _cached = null;
    _loaded = true;
    await _storage.delete(key: _accessKey);
    await _storage.delete(key: _refreshKey);
    _changes.add(null);
  }
}

/// Overridden in `main.dart` with the instance created at startup.
final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('sharedPreferencesProvider not overridden'),
);

final tokenStoreProvider = Provider<TokenStore>(
  (ref) => TokenStore(const FlutterSecureStorage()),
);
