import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../auth/data/me.dart';

class ProfileRepository {
  ProfileRepository(this._api);

  final ApiClient _api;

  /// Only fields present in [changes] are updated. `avatarMediaId: null` removes the avatar.
  Future<Me> updateProfile(Map<String, Object?> changes) => _api.patch(
    '/users/me/profile',
    body: changes,
    decode: (d) => Me.fromJson(d! as Map<String, dynamic>),
  );
}

final profileRepositoryProvider = Provider<ProfileRepository>(
  (ref) => ProfileRepository(ref.watch(apiClientProvider)),
);
