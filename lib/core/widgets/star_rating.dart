import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../theme/app_tokens.dart';

/// Read-only stars for a 0–5 value (half stars supported).
class StarRating extends StatelessWidget {
  const StarRating({super.key, required this.value, this.size = 16});

  final double value;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: l10n.ratingOutOfFive(value.toStringAsFixed(1)),
      child: ExcludeSemantics(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 1; i <= 5; i++)
              Icon(
                value >= i
                    ? Icons.star_rounded
                    : value >= i - 0.5
                    ? Icons.star_half_rounded
                    : Icons.star_outline_rounded,
                size: size,
                color: AppColors.rating,
              ),
          ],
        ),
      ),
    );
  }
}

/// Tappable 1–5 star input.
class StarRatingInput extends StatelessWidget {
  const StarRatingInput({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final int value;
  final ValueChanged<int> onChanged;

  static List<String> get labels => [
    l10n.rating1,
    l10n.rating2,
    l10n.rating3,
    l10n.rating4,
    l10n.rating5,
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 1; i <= 5; i++)
              IconButton(
                tooltip: '$i sao',
                iconSize: 40,
                onPressed: () => onChanged(i),
                icon: Icon(
                  i <= value ? Icons.star_rounded : Icons.star_outline_rounded,
                  color: AppColors.rating,
                ),
              ),
          ],
        ),
        Text(
          value == 0 ? l10n.tapToRate : labels[value - 1],
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
