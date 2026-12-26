import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_palette.dart';
import '../theme/app_text_styles.dart';

/// Shared action button. Emergency actions retain the semantic SOS red.
class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isDanger;
  final bool isOutlined;

  const PrimaryButton({super.key, required this.label, required this.onPressed, this.icon, this.isDanger = false, this.isOutlined = false});

  @override
  Widget build(BuildContext context) {
    final outlineColor = isDanger ? AppColors.sos : context.palette.brandForeground;
    final outlineTextColor = isDanger ? context.palette.sosText : context.palette.brandForeground;
    if (isOutlined) {
      return SizedBox(
        width: double.infinity,
        child: OutlinedButton.icon(
          onPressed: onPressed,
          icon: icon != null ? Icon(icon, color: outlineColor) : const SizedBox.shrink(),
          label: Text(label, style: AppTextStyles.button.copyWith(color: outlineTextColor)),
          style: OutlinedButton.styleFrom(
            side: BorderSide(color: outlineColor, width: 1.4),
            padding: const EdgeInsets.symmetric(vertical: 17, horizontal: 20),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(17)),
          ),
        ),
      );
    }
    final colors = isDanger ? const [AppColors.sos, AppColors.sosDark] : const [AppColors.brand, AppColors.primaryDark];
    return SizedBox(
      width: double.infinity,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: colors, begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(17),
          boxShadow: [BoxShadow(color: colors.last.withValues(alpha: onPressed == null ? 0.04 : 0.20), blurRadius: 16, offset: const Offset(0, 7))],
        ),
        child: ElevatedButton.icon(
          onPressed: onPressed,
          icon: icon != null ? Icon(icon, color: Colors.white) : const SizedBox.shrink(),
          label: Text(label, style: AppTextStyles.button.copyWith(color: Colors.white)),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            disabledBackgroundColor: Colors.transparent,
            foregroundColor: Colors.white,
            disabledForegroundColor: Colors.white70,
            shadowColor: Colors.transparent,
            elevation: 0,
            padding: const EdgeInsets.symmetric(vertical: 17, horizontal: 20),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(17)),
          ),
        ),
      ),
    );
  }
}
