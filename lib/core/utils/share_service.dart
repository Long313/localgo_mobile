import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

/// System share sheet. Behind a provider so tests can capture shared text.
class ShareService {
  Future<void> shareText(String text, {String? subject}) =>
      SharePlus.instance.share(ShareParams(text: text, subject: subject));
}

final shareServiceProvider = Provider<ShareService>((ref) => ShareService());
