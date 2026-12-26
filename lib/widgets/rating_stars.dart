import 'package:flutter/material.dart';

import '../theme/app_palette.dart';

/// Displays a rating value as a row of a star icon + numeric text
/// (keeps things simple and beginner-friendly rather than drawing
/// five individual partial stars).
class RatingStars extends StatelessWidget {
  final double rating;
  final double size;
  final Color color;

  const RatingStars({
    super.key,
    required this.rating,
    this.size = 15,
    this.color = const Color(0xFFF2A93B),
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.star_rounded, size: size, color: color),
        const SizedBox(width: 3),
        Text(
          rating.toStringAsFixed(1),
          style: TextStyle(
            fontSize: size * 0.8,
            fontWeight: FontWeight.w600,
            color: context.palette.textPrimary,
          ),
        ),
      ],
    );
  }
}
