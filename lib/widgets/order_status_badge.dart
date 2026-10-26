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

  @override
  Widget build(BuildContext context) {
    final color = _color;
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
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
