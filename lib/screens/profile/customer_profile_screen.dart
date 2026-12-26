import 'package:flutter/material.dart';

import '../../services/mock_repository.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_palette.dart';
import '../../theme/app_text_styles.dart';
import '../../utils/constants.dart';
import '../../utils/routes.dart';
import '../../widgets/app_bottom_nav.dart';

class CustomerProfileScreen extends StatelessWidget {
  const CustomerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final customer = MockRepository.instance.getCustomer();

    return Scaffold(
      appBar: AppBar(title: const Text('حسابي')),
      bottomNavigationBar: const AppBottomNav(currentIndex: 3),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppConstants.spacingMd),
          children: [
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                    child: Text(
                      customer.avatarLabel,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: context.palette.brandForeground,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(customer.name, style: AppTextStyles.heading2),
                  const SizedBox(height: 4),
                  Text(customer.phone, style: AppTextStyles.bodySecondary),
                ],
              ),
            ),
            const SizedBox(height: AppConstants.spacingLg),
            Container(
              decoration: BoxDecoration(
                color: context.palette.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: context.palette.border),
              ),
              child: Column(
                children: [
                  _InfoTile(
                    icon: Icons.phone_outlined,
                    label: 'رقم الجوال',
                    value: customer.phone,
                  ),
                  const Divider(height: 1),
                  _InfoTile(
                    icon: Icons.email_outlined,
                    label: 'البريد الإلكتروني',
                    value: customer.email,
                  ),
                  const Divider(height: 1),
                  _InfoTile(
                    icon: Icons.location_on_outlined,
                    label: 'العنوان',
                    value: customer.address,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppConstants.spacingLg),
            _MenuTile(
              icon: Icons.list_alt_outlined,
              label: 'طلباتي',
              onTap: () => Navigator.pushNamed(context, AppRoutes.orders),
            ),
            _MenuTile(
              icon: Icons.chat_bubble_outline,
              label: 'الرسائل',
              onTap: () => Navigator.pushNamed(context, AppRoutes.messages),
            ),
            _MenuTile(
              icon: Icons.settings_outlined,
              label: 'الإعدادات',
              onTap: () => Navigator.pushNamed(context, AppRoutes.settings),
            ),
            _MenuTile(
              icon: Icons.help_outline,
              label: 'المساعدة والدعم',
              onTap: () {},
            ),
            _MenuTile(
              icon: Icons.logout,
              label: 'تسجيل الخروج',
              iconColor: AppColors.sos,
              textColor: context.palette.sosText,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: context.palette.brandForeground),
      title: Text(label, style: AppTextStyles.caption),
      subtitle: Text(value, style: AppTextStyles.body),
    );
  }
}

class _MenuTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? iconColor;
  final Color? textColor;

  const _MenuTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.iconColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: context.palette.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: context.palette.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          leading: Icon(icon, color: iconColor ?? textColor ?? context.palette.textPrimary),
          title: Text(label, style: AppTextStyles.body.copyWith(color: textColor)),
          trailing: Icon(
            Icons.chevron_left,
            color: context.palette.textSecondary,
          ),
          onTap: onTap,
        ),
      ),
    );
  }
}
