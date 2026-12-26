import 'package:flutter/material.dart';

import '../models/technician_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_palette.dart';
import '../theme/app_text_styles.dart';
import 'rating_stars.dart';

/// A card summarizing a technician: name, profession, distance, rating,
/// completed jobs, verified badge, availability and a short description.
class TechnicianCard extends StatelessWidget {
  final TechnicianModel technician;
  final VoidCallback onTap;

  const TechnicianCard({
    super.key,
    required this.technician,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: context.palette.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: context.palette.border),
        ),
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Avatar(
              label: technician.avatarLabel,
              available: technician.available,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          technician.name,
                          style: AppTextStyles.heading3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (technician.verified) ...[
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.verified,
                          size: 16,
                          color: AppColors.verifiedBadge,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    technician.profession,
                    style: AppTextStyles.bodySecondary,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      RatingStars(rating: technician.rating),
                      const SizedBox(width: 10),
                      Icon(
                        Icons.work_outline,
                        size: 14,
                        color: context.palette.textSecondary,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        '${technician.completedJobs}',
                        style: AppTextStyles.caption,
                      ),
                      const SizedBox(width: 10),
                      Icon(
                        Icons.location_on_outlined,
                        size: 14,
                        color: context.palette.textSecondary,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        '${technician.distanceKm.toStringAsFixed(1)} كم',
                        style: AppTextStyles.caption,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    technician.description,
                    style: AppTextStyles.bodySecondary,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  final String label;
  final bool available;

  const _Avatar({required this.label, required this.available});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CircleAvatar(
          radius: 26,
          backgroundColor: AppColors.primary.withValues(alpha: 0.1),
          child: Text(
            label,
            style: TextStyle(
              color: context.palette.brandForeground,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: available
                  ? AppColors.success
                  : context.palette.textSecondary,
              shape: BoxShape.circle,
              border: Border.all(color: context.palette.surface, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}
