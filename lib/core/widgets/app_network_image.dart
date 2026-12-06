import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_config.dart';
import 'skeleton.dart';

/// Turns a media URL from the API into an absolute URL. The backend returns
/// either an absolute CDN URL or a path like `/api/v1/media/<id>/file`.
final mediaUrlProvider = Provider<String Function(String)>((ref) {
  final base = Uri.parse(ref.watch(appConfigProvider).apiBaseUrl);
  return (url) => base.resolve(url).toString();
});

/// Widths the API can serve instead of the original (`?w=`, see media.rs).
const _variants = [400, 1080];

/// Picks the smallest server copy that still covers [pixels]. Absolute (CDN)
/// URLs are left alone.
@visibleForTesting
String sizedMediaUrl(String url, int pixels) {
  if (!url.startsWith('/')) return url;
  for (final w in _variants) {
    if (pixels <= w) return '$url?w=$w';
  }
  return url;
}

/// Network image with a skeleton while loading and a neutral placeholder on error.
class AppNetworkImage extends ConsumerWidget {
  const AppNetworkImage({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
    this.semanticLabel,
    this.cacheWidth,
  });

  final String? url;
  final BoxFit fit;
  final String? semanticLabel;

  /// Pixel width to download and decode. Defaults to the screen width, so a
  /// full-size photo never takes more memory than the screen can show.
  final int? cacheWidth;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (url == null) return const _ImagePlaceholder();
    final width =
        cacheWidth ??
        (MediaQuery.sizeOf(context).width *
                MediaQuery.devicePixelRatioOf(context))
            .round();
    return Image.network(
      ref.watch(mediaUrlProvider)(sizedMediaUrl(url!, width)),
      fit: fit,
      semanticLabel: semanticLabel,
      cacheWidth: width,
      loadingBuilder: (context, child, progress) =>
          progress == null ? child : const SkeletonBox(),
      errorBuilder: (context, error, stack) {
        if (kDebugMode) debugPrint('AppNetworkImage failed: $url → $error');
        return const _ImagePlaceholder();
      },
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ColoredBox(
      color: scheme.surfaceContainerHighest,
      child: Center(
        child: Icon(
          Icons.image_outlined,
          color: scheme.onSurfaceVariant,
          size: 32,
        ),
      ),
    );
  }
}
