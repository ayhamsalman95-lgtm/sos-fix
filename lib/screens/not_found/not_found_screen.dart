import 'package:flutter/material.dart';

import '../../theme/app_palette.dart';
import '../../theme/app_text_styles.dart';
import '../../utils/constants.dart';
import '../../utils/routes.dart';
import '../../widgets/primary_button.dart';

/// Shown when a requested route does not exist, or when its arguments
/// are missing or of the wrong type. Replaces the old fallback to Home.
class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      appBar: AppBar(
        title: const Text(
          'الصفحة غير متاحة',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.spacingLg,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.search_off_rounded,
                  size: 64,
                  color: context.palette.textSecondary,
                ),
                const SizedBox(height: AppConstants.spacingMd),
                const Text(
                  'الصفحة المطلوبة غير متاحة',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.heading2,
                ),
                const SizedBox(height: AppConstants.spacingSm),
                const Text(
                  'قد يكون الرابط غير صحيح، أو أن العنصر المطلوب لم يعد موجوداً في النسخة التجريبية.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodySecondary,
                ),
                const SizedBox(height: AppConstants.spacingLg),
                PrimaryButton(
                  label: 'العودة إلى الرئيسية',
                  icon: Icons.home_rounded,
                  onPressed: () => Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRoutes.home,
                    (route) => false,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
