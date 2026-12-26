import 'package:flutter/material.dart';

import '../data/service_photos.dart';
import '../models/service_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_palette.dart';
import '../theme/app_text_styles.dart';

/// A tappable card showing a single service category and its Arabic name.
///
/// When a local photograph is registered for the service (see
/// `servicePhotoRegistry`), the card shows a square photo as its main visual,
/// with the name below. Otherwise it shows the original icon design. If the
/// photo cannot be loaded, the same icon design is shown inside the square.
class ServiceCard extends StatelessWidget {
  final ServiceModel service;
  final VoidCallback onTap;

  /// Optional explicit asset path. When null, the path is looked up in the
  /// photo registry by [ServiceModel.id].
  final String? photoAssetPath;

  const ServiceCard({
    super.key,
    required this.service,
    required this.onTap,
    this.photoAssetPath,
  });

  @override
  Widget build(BuildContext context) {
    final photoPath = photoAssetPath ?? servicePhotoAssetFor(service.id);
    final palette = context.palette;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: palette.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: palette.border),
        ),
        child: photoPath == null
            ? _buildIconLayout()
            : _buildPhotoLayout(photoPath),
      ),
    );
  }

  /// Original icon-based design, used when no photo is registered.
  Widget _buildIconLayout() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          _IconBadge(icon: service.icon, size: 40, iconSize: 22),
          const SizedBox(height: 5),
          Flexible(child: _name(fontSize: 12)),
        ],
      ),
    );
  }

  /// Square photo as the dominant visual, with the name below it.
  Widget _buildPhotoLayout(String path) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AspectRatio(
          aspectRatio: 1,
          child: Image.asset(
            path,
            fit: BoxFit.cover,
            gaplessPlayback: true,
            semanticLabel: service.nameAr,
            errorBuilder: (context, error, stackTrace) => ColoredBox(
              color: AppColors.primary.withValues(alpha: 0.08),
              child: Center(
                child: _IconBadge(icon: service.icon, size: 56, iconSize: 30),
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
            child: Center(child: _name(fontSize: 13)),
          ),
        ),
      ],
    );
  }

  Widget _name({required double fontSize}) {
    return Text(
      service.nameAr,
      textAlign: TextAlign.center,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: AppTextStyles.body.copyWith(
        fontSize: fontSize,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

/// Circular tinted icon used by both the icon layout and the photo fallback.
class _IconBadge extends StatelessWidget {
  final IconData icon;
  final double size;
  final double iconSize;

  const _IconBadge({
    required this.icon,
    required this.size,
    required this.iconSize,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.08),
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        color: context.palette.brandForeground,
        size: iconSize,
      ),
    );
  }
}
