import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../utils/constants.dart';
import '../../utils/routes.dart';

/// Minimal charcoal launch screen with a focused emerald brand mark.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) Navigator.pushReplacementNamed(context, AppRoutes.home);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101214),
      body: Stack(
        children: [
          Positioned(
            top: -110,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.brand.withValues(alpha: 0.10),
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 94,
                  height: 94,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1E21),
                    borderRadius: BorderRadius.circular(27),
                    border: Border.all(color: const Color(0xFF30383C)),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'F',
                    style: TextStyle(
                      color: Color(0xFF55D6A3),
                      fontSize: 62,
                      height: 1,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -4,
                    ),
                  ),
                ),
                const SizedBox(height: 21),
                const Text(
                  'FIXIO',
                  style: TextStyle(
                    color: Color(0xFFF2F5F4),
                    fontSize: 31,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 4,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  AppConstants.slogan,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Color(0xFFADB8B4), fontSize: 13),
                ),
                const SizedBox(height: 42),
                const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    color: Color(0xFF55D6A3),
                    strokeWidth: 2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
