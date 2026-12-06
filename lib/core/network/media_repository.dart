import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/media_ref.dart';
import 'api_client.dart';

/// Image uploads (JPEG/PNG/WebP). The server re-encodes the file and strips
/// EXIF/GPS metadata; the returned [MediaRef] points at the stored copy.
class MediaRepository {
  MediaRepository(this._api);

  final ApiClient _api;

  Future<MediaRef> uploadImage(String filePath, String filename) => _api.upload(
    '/media/images',
    filePath: filePath,
    filename: filename,
    decode: (d) => MediaRef.fromJsonOrNull(d)!,
  );
}

final mediaRepositoryProvider = Provider<MediaRepository>(
  (ref) => MediaRepository(ref.watch(apiClientProvider)),
);
