import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../models/media_ref.dart';
import 'app_network_image.dart';

/// Circular avatar; falls back to the first letter of the name.
class Avatar extends StatelessWidget {
  const Avatar({
    super.key,
    required this.media,
    required this.name,
    this.size = 40,
  });

  final MediaRef? media;
  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      label: l10n.avatarOf(name),
      image: true,
      child: ClipOval(
        child: SizedBox.square(
          dimension: size,
          child: media != null
              ? AppNetworkImage(url: media!.url, cacheWidth: (size * 3).round())
              : ColoredBox(
                  color: scheme.primaryContainer,
                  child: Center(
                    child: Text(
                      name.isEmpty ? '?' : name.characters.first.toUpperCase(),
                      style: TextStyle(
                        fontSize: size * 0.4,
                        color: scheme.onPrimaryContainer,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
