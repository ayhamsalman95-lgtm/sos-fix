import 'package:flutter/material.dart';

import '../models/technician_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_palette.dart';
import '../theme/app_text_styles.dart';
import 'rating_stars.dart';

/// Compact technician profile preview.
class TechnicianCard extends StatelessWidget {
  final TechnicianModel technician;
  final VoidCallback onTap;

  const TechnicianCard({super.key, required this.technician, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Material(
      color: palette.surface,
      borderRadius: BorderRadius.circular(22),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: palette.border),
            boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: 0.045), blurRadius: 16, offset: const Offset(0, 6))],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Avatar(label: technician.avatarLabel, available: technician.available),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(child: Text(technician.name, style: AppTextStyles.heading3.copyWith(fontWeight: FontWeight.w800), overflow: TextOverflow.ellipsis)),
                        if (technician.verified) ...[const SizedBox(width: 5), const Icon(Icons.verified_rounded, size: 17, color: AppColors.verifiedBadge)],
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(technician.profession, style: AppTextStyles.bodySecondary.copyWith(color: palette.textSecondary)),
                    const SizedBox(height: 9),
                    Wrap(
                      spacing: 10,
                      runSpacing: 5,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        RatingStars(rating: technician.rating),
                        _Meta(icon: Icons.work_outline_rounded, value: '${technician.completedJobs}', color: palette.textSecondary),
                        _Meta(icon: Icons.location_on_outlined, value: '${technician.distanceKm.toStringAsFixed(1)} كم', color: palette.textSecondary),
                      ],
                    ),
                    const SizedBox(height: 7),
                    Text(technician.description, style: AppTextStyles.bodySecondary.copyWith(color: palette.textSecondary), maxLines: 2, overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  final IconData icon;
  final String value;
  final Color color;

  const _Meta({required this.icon, required this.value, required this.color});

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [Icon(icon, size: 14, color: color), const SizedBox(width: 3), Text(value, style: AppTextStyles.caption.copyWith(color: color))],
  );
}

class _Avatar extends StatelessWidget {
  final String label;
  final bool available;

  const _Avatar({required this.label, required this.available});

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      CircleAvatar(
        radius: 29,
        backgroundColor: context.palette.surfaceVariant,
        child: Text(label, style: TextStyle(color: context.palette.brandForeground, fontWeight: FontWeight.w800, fontSize: 17)),
      ),
      Positioned(
        bottom: 0,
        right: 0,
        child: Container(
          width: 13,
          height: 13,
          decoration: BoxDecoration(color: available ? AppColors.success : context.palette.textSecondary, shape: BoxShape.circle, border: Border.all(color: context.palette.surface, width: 2)),
        ),
      ),
    ],
  );
}
