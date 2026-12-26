import 'package:flutter/material.dart';

import '../data/service_photos.dart';
import '../models/service_model.dart';
import '../theme/app_palette.dart';
import '../theme/app_text_styles.dart';

/// Compact service tile sized for a denser, faster-scanning home grid.
class ServiceCard extends StatelessWidget {
  final ServiceModel service;
  final VoidCallback onTap;
  final String? photoAssetPath;

  const ServiceCard({super.key, required this.service, required this.onTap, this.photoAssetPath});

  @override
  Widget build(BuildContext context) {
    final photoPath = photoAssetPath ?? servicePhotoAssetFor(service.id);
    final palette = context.palette;
    return Material(
      color: palette.surface,
      borderRadius: BorderRadius.circular(17),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(17),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(17),
            border: Border.all(color: palette.border),
          ),
          child: photoPath == null ? _buildIconLayout(context) : _buildPhotoLayout(photoPath),
        ),
      ),
    );
  }

  Widget _buildIconLayout(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 7),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        _IconBadge(icon: service.icon, size: 44, iconSize: 22),
        const SizedBox(height: 8),
        Flexible(child: _name(fontSize: 12)),
      ],
    ),
  );

  Widget _buildPhotoLayout(String path) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Expanded(
        child: Image.asset(
          path,
          fit: BoxFit.cover,
          gaplessPlayback: true,
          semanticLabel: service.nameAr,
          errorBuilder: (context, error, stackTrace) => ColoredBox(
            color: context.palette.surfaceVariant,
            child: Center(child: _IconBadge(icon: service.icon, size: 44, iconSize: 22)),
          ),
        ),
      ),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 7), child: _name(fontSize: 12)),
    ],
  );

  Widget _name({required double fontSize}) => Text(
    service.nameAr,
    textAlign: TextAlign.center,
    maxLines: 2,
    overflow: TextOverflow.ellipsis,
    style: AppTextStyles.body.copyWith(fontSize: fontSize, fontWeight: FontWeight.w700),
  );
}

class _IconBadge extends StatelessWidget {
  final IconData icon;
  final double size;
  final double iconSize;

  const _IconBadge({required this.icon, required this.size, required this.iconSize});

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: context.palette.surfaceVariant,
      borderRadius: BorderRadius.circular(14),
    ),
    alignment: Alignment.center,
    child: Icon(icon, color: context.palette.brandForeground, size: iconSize),
  );
}
