import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_palette.dart';
import '../theme/app_text_styles.dart';

/// A standard filled button used across the app.
/// Set [isDanger] to true for urgent/SOS actions (red background).
class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isDanger;
  final bool isOutlined;

  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.isDanger = false,
    this.isOutlined = false,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = isDanger ? AppColors.sosDark : AppColors.primary;
    // Outlined buttons draw on the page background, so they use the
    // theme-aware brand foreground (lighter blue in dark mode).
    final outlineColor = isDanger
        ? AppColors.sos
        : context.palette.brandForeground;
    final outlineTextColor = isDanger
        ? context.palette.sosText
        : context.palette.brandForeground;

    if (isOutlined) {
      return SizedBox(
        width: double.infinity,
        child: OutlinedButton.icon(
          onPressed: onPressed,
          icon: icon != null
              ? Icon(icon, color: outlineColor)
              : const SizedBox.shrink(),
          label: Text(
            label,
            style: AppTextStyles.button.copyWith(color: outlineTextColor),
          ),
          style: OutlinedButton.styleFrom(
            side: BorderSide(color: outlineColor, width: 1.4),
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
      );
    }

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: icon != null
            ? Icon(icon, color: AppColors.textOnPrimary)
            : const SizedBox.shrink(),
        label: Text(label, style: AppTextStyles.button),
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}
