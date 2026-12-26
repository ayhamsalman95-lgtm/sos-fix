import 'package:flutter/material.dart';

import '../models/order_model.dart';
import '../theme/app_colors.dart';

/// A colored chip that displays an order's current status in Arabic.
class OrderStatusBadge extends StatelessWidget {
  final OrderStatus status;

  const OrderStatusBadge({super.key, required this.status});

  Color get _color {
    switch (status) {
      case OrderStatus.newOrder:
        return AppColors.statusNew;
      case OrderStatus.accepted:
        return AppColors.statusAccepted;
      case OrderStatus.technicianOnTheWay:
        return AppColors.statusOnTheWay;
      case OrderStatus.technicianArrived:
        return AppColors.statusArrived;
      case OrderStatus.inProgress:
        return AppColors.statusInProgress;
      case OrderStatus.completed:
        return AppColors.statusCompleted;
      case OrderStatus.cancelled:
        return AppColors.statusCancelled;
    }
  }

  /// Text colors are separate from the original status accents and meet WCAG AA.
  static Color foregroundColor(OrderStatus status, Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    switch (status) {
      case OrderStatus.newOrder:
        return isDark ? const Color(0xFFBDBDBD) : const Color(0xFF626B78);
      case OrderStatus.accepted:
        return isDark ? const Color(0xFF8FB3F0) : const Color(0xFF244C91);
      case OrderStatus.technicianOnTheWay:
        return isDark ? const Color(0xFFFFD080) : const Color(0xFF805000);
      case OrderStatus.technicianArrived:
        return isDark ? const Color(0xFF5FD4C5) : const Color(0xFF00665B);
      case OrderStatus.inProgress:
        return isDark ? const Color(0xFFFFB45E) : const Color(0xFF8A4300);
      case OrderStatus.completed:
        return isDark ? const Color(0xFF73D58A) : const Color(0xFF176B2D);
      case OrderStatus.cancelled:
        return isDark ? const Color(0xFFFF8A91) : AppColors.sosDark;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _color;
    final textColor = foregroundColor(status, Theme.of(context).brightness);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        status.labelAr,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
