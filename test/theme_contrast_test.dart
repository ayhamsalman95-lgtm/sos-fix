import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:test_app3/models/order_model.dart';
import 'package:test_app3/screens/request/service_request_screen.dart';
import 'package:test_app3/theme/app_theme.dart';
import 'package:test_app3/theme/app_colors.dart';
import 'package:test_app3/theme/app_palette.dart';
import 'package:test_app3/theme/color_contrast.dart';
import 'package:test_app3/utils/routes.dart';
import 'package:test_app3/widgets/order_status_badge.dart';
import 'package:test_app3/widgets/primary_button.dart';

void main() {
  const minimum = 4.5;

  group('semantic theme text contrast', () {
    test('primary and secondary text meet AA on light and dark surfaces', () {
      for (final palette in [AppPalette.light, AppPalette.dark]) {
        for (final background in [palette.background, palette.surface]) {
          expect(ColorContrast.ratio(palette.textPrimary, background), greaterThanOrEqualTo(minimum));
          expect(ColorContrast.ratio(palette.textSecondary, background), greaterThanOrEqualTo(minimum));
        }
      }
    });

    test('brand foreground meets AA on its theme surface', () {
      expect(ColorContrast.ratio(AppPalette.light.brandForeground, AppPalette.light.surface), greaterThanOrEqualTo(minimum));
      expect(ColorContrast.ratio(AppPalette.dark.brandForeground, AppPalette.dark.surface), greaterThanOrEqualTo(minimum));
    });

    test('SOS text and emergency fills meet AA in both themes', () {
      expect(AppPalette.light.sosText, AppColors.sosDark);
      expect(ColorContrast.ratio(AppPalette.light.sosText, AppPalette.light.surface), greaterThanOrEqualTo(minimum));
      expect(ColorContrast.ratio(AppPalette.dark.sosText, AppPalette.dark.surface), greaterThanOrEqualTo(minimum));
      expect(ColorContrast.ratio(Colors.white, AppColors.sosDark), greaterThanOrEqualTo(minimum));
      final lightWarning = Color.alphaBlend(AppColors.sos.withValues(alpha: 0.08), AppPalette.light.surface);
      final darkWarning = Color.alphaBlend(AppColors.sos.withValues(alpha: 0.08), AppPalette.dark.surface);
      expect(ColorContrast.ratio(AppPalette.light.sosText, lightWarning), greaterThanOrEqualTo(minimum));
      expect(ColorContrast.ratio(AppPalette.dark.sosText, darkWarning), greaterThanOrEqualTo(minimum));
      expect(AppColors.sos, const Color(0xFFE63946));
    });

    test('success text meets AA on the tinted availability surface', () {
      final lightTint = Color.alphaBlend(AppColors.success.withValues(alpha: 0.1), AppPalette.light.surface);
      final darkTint = Color.alphaBlend(AppColors.success.withValues(alpha: 0.1), AppPalette.dark.surface);
      expect(ColorContrast.ratio(AppPalette.light.successText, lightTint), greaterThanOrEqualTo(minimum));
      expect(ColorContrast.ratio(AppPalette.dark.successText, darkTint), greaterThanOrEqualTo(minimum));
    });
  });

  group('order status badge text contrast', () {
    test('every status label meets AA in light and dark themes', () {
      for (final brightness in Brightness.values) {
        final surface = brightness == Brightness.light ? AppPalette.light.surface : AppPalette.dark.surface;
        for (final status in OrderStatus.values) {
          final tinted = Color.alphaBlend(_statusAccent(status).withValues(alpha: 0.1), surface);
          final foreground = OrderStatusBadge.foregroundColor(status, brightness);
          expect(ColorContrast.ratio(foreground, tinted), greaterThanOrEqualTo(minimum), reason: '$status on $brightness badge');
        }
      }
    });

    test('new status uses a lighter semantic foreground in dark mode', () {
      final light = OrderStatusBadge.foregroundColor(OrderStatus.newOrder, Brightness.light);
      final dark = OrderStatusBadge.foregroundColor(OrderStatus.newOrder, Brightness.dark);
      expect(light, const Color(0xFF626B78));
      expect(dark, const Color(0xFFBDBDBD));
      final darkTint = Color.alphaBlend(AppColors.statusNew.withValues(alpha: 0.1), AppPalette.dark.surface);
      expect(ColorContrast.ratio(dark, darkTint), greaterThanOrEqualTo(minimum));
    });
  });

  group('emergency UI text and icon separation', () {
    testWidgets('outlined danger button uses accessible text and original red icon', (tester) async {
      for (final entry in [
        (AppTheme.light, AppPalette.light),
        (AppTheme.dark, AppPalette.dark),
      ]) {
        await tester.pumpWidget(
          MaterialApp(
            theme: entry.$1,
            themeAnimationDuration: Duration.zero,
            home: Scaffold(
              body: PrimaryButton(
                label: 'إجراء طارئ',
                icon: Icons.warning_amber_rounded,
                isDanger: true,
                isOutlined: true,
                onPressed: () {},
              ),
            ),
          ),
        );
        final label = tester.widget<Text>(find.text('إجراء طارئ'));
        final icon = tester.widget<Icon>(find.byIcon(Icons.warning_amber_rounded));
        expect(label.style?.color, entry.$2.sosText);
        expect(icon.color, AppColors.sos);
      }
    });

    testWidgets('service-request warning text adapts while warning icon stays red', (tester) async {
      for (final entry in [
        (AppTheme.light, AppPalette.light),
        (AppTheme.dark, AppPalette.dark),
      ]) {
        await tester.pumpWidget(
          MaterialApp(
            theme: entry.$1,
            themeAnimationDuration: Duration.zero,
            home: ServiceRequestScreen(
              args: const ServiceRequestArgs(
                serviceId: 'electricity',
                isEmergency: true,
              ),
            ),
          ),
        );
        final warning = tester.widget<Text>(
          find.text('طلب طارئ - سيتم إعطاؤه أولوية في الاستجابة'),
        );
        final icon = tester.widget<Icon>(find.byIcon(Icons.warning_amber_rounded));
        expect(warning.style?.color, entry.$2.sosText);
        expect(icon.color, AppColors.sos);
      }
    });
  });
}

Color _statusAccent(OrderStatus status) {
  switch (status) {
    case OrderStatus.newOrder: return AppColors.statusNew;
    case OrderStatus.accepted: return AppColors.statusAccepted;
    case OrderStatus.technicianOnTheWay: return AppColors.statusOnTheWay;
    case OrderStatus.technicianArrived: return AppColors.statusArrived;
    case OrderStatus.inProgress: return AppColors.statusInProgress;
    case OrderStatus.completed: return AppColors.statusCompleted;
    case OrderStatus.cancelled: return AppColors.statusCancelled;
  }
}
