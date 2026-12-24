import 'package:flutter/material.dart';

import 'services/theme_controller.dart';
import 'theme/app_theme.dart';
import 'utils/constants.dart';
import 'utils/routes.dart';

void main() {
  runApp(const SosFixApp());
}

class SosFixApp extends StatelessWidget {
  const SosFixApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Rebuild MaterialApp whenever the user picks a theme so that Material
    // widgets switch immediately. Light is the default.
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.mode,
      builder: (context, mode, _) {
        return MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: mode,
          initialRoute: AppRoutes.splash,
          onGenerateRoute: AppRoutes.generateRoute,
          builder: (context, child) {
            return Directionality(
              textDirection: TextDirection.rtl,
              child: child ?? const SizedBox.shrink(),
            );
          },
        );
      },
    );
  }
}
