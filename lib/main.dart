import 'package:flutter/material.dart';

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
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.light,
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppRoutes.generateRoute,
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
