import 'package:flutter/material.dart';

import '../models/technician_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_palette.dart';
import '../theme/app_text_styles.dart';
import 'rating_stars.dart';

/// Dense technician preview with a compact profile and metadata row.
class TechnicianCard extends StatelessWidget {
  final TechnicianModel technician;
  final VoidCallback onTap;

  const TechnicianCard({super.key, required this.technician, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Material(
      color: palette.surface,
      borderRadius: BorderRadius.circular(17),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(17),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(17),
            border: Border.all(color: palette.border),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _Avatar(label: technician.avatarLabel, available: technician.available),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Flexible(child: Text(technician.name, style: AppTextStyles.heading3.copyWith(fontSize: 14, fontWeight: FontWeight.w800), overflow: TextOverflow.ellipsis)),
                        if (technician.verified) ...[const SizedBox(width: 4), const Icon(Icons.verified_rounded, size: 15, color: AppColors.verifiedBadge)],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(technician.profession, style: AppTextStyles.bodySecondary.copyWith(fontSize: 11, color: palette.textSecondary)),
                    const SizedBox(height: 5),
                    Wrap(
                      spacing: 8,
                      runSpacing: 3,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        RatingStars(rating: technician.rating),
                        _Meta(icon: Icons.work_outline_rounded, value: '${technician.completedJobs}', color: palette.textSecondary),
                        _Meta(icon: Icons.location_on_outlined, value: '${technician.distanceKm.toStringAsFixed(1)} كم', color: palette.textSecondary),
                      ],
                    ),
                    if (technician.description.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(technician.description, style: AppTextStyles.bodySecondary.copyWith(fontSize: 10.5, color: palette.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis),
                    ],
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
    children: [Icon(icon, size: 12, color: color), const SizedBox(width: 2), Text(value, style: AppTextStyles.caption.copyWith(fontSize: 10, color: color))],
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
        radius: 24,
        backgroundColor: context.palette.surfaceVariant,
        child: Text(label, style: TextStyle(color: context.palette.brandForeground, fontWeight: FontWeight.w800, fontSize: 15)),
      ),
      Positioned(
        bottom: 0,
        right: 0,
        child: Container(
          width: 11,
          height: 11,
          decoration: BoxDecoration(color: available ? AppColors.success : context.palette.textSecondary, shape: BoxShape.circle, border: Border.all(color: context.palette.surface, width: 2)),
        ),
      ),
    ],
  );
}
