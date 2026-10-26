import 'package:flutter/material.dart';
import '../../services/theme_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../utils/constants.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifications = true;

  @override
  Widget build(BuildContext context) {
    final currentMode = ThemeController.mode.value;

    return Scaffold(
      appBar: AppBar(
        title: const Text('الإعدادات'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppConstants.spacingMd),
          children: [
            _SectionCard(
              children: [
                SwitchListTile(
                  value: _notifications,
                  onChanged: (v) {
                    setState(() => _notifications = v);
                  },
                  title: const Text(
                    'الإشعارات',
                    style: AppTextStyles.body,
                  ),
                  subtitle: const Text(
                    'تنبيهات حالة الطلب والرسائل',
                    style: AppTextStyles.caption,
                  ),
                  activeThumbColor: AppColors.primary,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(
                    Icons.palette_outlined,
                    color: AppColors.primary,
                  ),
                  title: const Text(
                    'المظهر',
                    style: AppTextStyles.body,
                  ),
                  subtitle: Text(
                    _themeModeName(currentMode),
                    style: AppTextStyles.caption,
                  ),
                  trailing: const Icon(Icons.chevron_left),
                  onTap: _showThemeDialog,
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spacingMd),
            _SectionCard(
              children: [
                const ListTile(
                  leading: Icon(
                    Icons.language_outlined,
                    color: AppColors.primary,
                  ),
                  title: Text(
                    'اللغة',
                    style: AppTextStyles.body,
                  ),
                  trailing: Text(
                    'العربية',
                    style: AppTextStyles.bodySecondary,
                  ),
                ),
                const Divider(height: 1),
                const ListTile(
                  leading: Icon(
                    Icons.info_outline,
                    color: AppColors.primary,
                  ),
                  title: Text(
                    'عن التطبيق',
                    style: AppTextStyles.body,
                  ),
                  trailing: Text(
                    '${AppConstants.appName} v1.0',
                    style: AppTextStyles.bodySecondary,
                  ),
                ),
                const Divider(height: 1),
                const ListTile(
                  leading: Icon(
                    Icons.privacy_tip_outlined,
                    color: AppColors.primary,
                  ),
                  title: Text(
                    'سياسة الخصوصية',
                    style: AppTextStyles.body,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _themeModeName(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'فاتح';
      case ThemeMode.dark:
        return 'داكن';
      case ThemeMode.system:
        return 'حسب النظام';
    }
  }

  void _showThemeDialog() {
    final currentMode = ThemeController.mode.value;

    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Padding(
                  padding: EdgeInsets.all(12),
                  child: Text(
                    'اختيار المظهر',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                RadioListTile<ThemeMode>(
                  value: ThemeMode.light,
                  groupValue: currentMode,
                  onChanged: (value) {
                    if (value != null) {
                      ThemeController.setMode(value);
                      Navigator.pop(context);
                      setState(() {});
                    }
                  },
                  title: const Text('فاتح'),
                  secondary: const Icon(Icons.light_mode_outlined),
                ),
                RadioListTile<ThemeMode>(
                  value: ThemeMode.dark,
                  groupValue: currentMode,
                  onChanged: (value) {
                    if (value != null) {
                      ThemeController.setMode(value);
                      Navigator.pop(context);
                      setState(() {});
                    }
                  },
                  title: const Text('داكن'),
                  secondary: const Icon(Icons.dark_mode_outlined),
                ),
                RadioListTile<ThemeMode>(
                  value: ThemeMode.system,
                  groupValue: currentMode,
                  onChanged: (value) {
                    if (value != null) {
                      ThemeController.setMode(value);
                      Navigator.pop(context);
                      setState(() {});
                    }
                  },
                  title: const Text('حسب النظام'),
                  secondary: const Icon(Icons.settings_suggest_outlined),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SectionCard extends StatelessWidget {
  final List<Widget> children;

  const _SectionCard({
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: children,
      ),
    );
  }
}