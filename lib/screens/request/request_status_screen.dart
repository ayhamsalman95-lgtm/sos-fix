import 'package:flutter/material.dart';

import '../../models/order_model.dart';
import '../../services/mock_repository.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_palette.dart';
import '../../theme/app_text_styles.dart';
import '../../utils/constants.dart';
import '../../utils/routes.dart';
import '../../widgets/order_status_badge.dart';
import '../../widgets/primary_button.dart';

/// Shows the request number + live status timeline for a single order.
class RequestStatusScreen extends StatefulWidget {
  final RequestStatusArgs args;

  const RequestStatusScreen({super.key, required this.args});

  @override
  State<RequestStatusScreen> createState() => _RequestStatusScreenState();
}

class _RequestStatusScreenState extends State<RequestStatusScreen> {
  static const _steps = [
    OrderStatus.newOrder,
    OrderStatus.accepted,
    OrderStatus.technicianOnTheWay,
    OrderStatus.technicianArrived,
    OrderStatus.inProgress,
    OrderStatus.completed,
  ];

  void _advance() {
    setState(() {
      MockRepository.instance.advanceOrderStatus(widget.args.orderId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final order = MockRepository.instance.getOrderById(widget.args.orderId);

    if (order == null) {
      return const Scaffold(
        body: Center(child: Text('لم يتم العثور على الطلب')),
      );
    }

    final service = MockRepository.instance.getServiceById(order.serviceId);
    final currentIndex = _steps.indexOf(order.status);

    return Scaffold(
      appBar: AppBar(title: const Text('حالة الطلب')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppConstants.spacingMd),
          children: [
            if (widget.args.justSubmitted)
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: AppConstants.spacingMd),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.success.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: AppColors.success.withValues(alpha: 0.3),
                  ),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.check_circle,
                      color: AppColors.success,
                      size: 36,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'تم إرسال طلبك بنجاح',
                      style: AppTextStyles.heading3,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'رقم الطلب: ${order.requestNumber}',
                      style: AppTextStyles.bodySecondary,
                    ),
                  ],
                ),
              ),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: context.palette.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: context.palette.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(order.requestNumber, style: AppTextStyles.heading3),
                      OrderStatusBadge(status: order.status),
                    ],
                  ),
                  const Divider(height: 24),
                  _InfoRow(label: 'الخدمة', value: service?.nameAr ?? '-'),
                  _InfoRow(label: 'المشكلة', value: order.problemDescription),
                  _InfoRow(label: 'العنوان', value: order.address),
                  _InfoRow(label: 'الوقت المفضل', value: order.preferredTime),
                  if (order.notes.isNotEmpty)
                    _InfoRow(label: 'ملاحظات', value: order.notes),
                ],
              ),
            ),
            const SizedBox(height: AppConstants.spacingLg),
            Text('تتبع الطلب', style: AppTextStyles.heading3),
            const SizedBox(height: AppConstants.spacingMd),
            if (order.status == OrderStatus.cancelled)
              const Text(
                'تم إلغاء هذا الطلب',
                style: TextStyle(color: context.palette.sosText),
              )
            else
              Column(
                children: List.generate(_steps.length, (index) {
                  final done = index <= currentIndex;
                  final isLast = index == _steps.length - 1;
                  return _TimelineTile(
                    label: _steps[index].labelAr,
                    done: done,
                    isLast: isLast,
                  );
                }),
              ),
            const SizedBox(height: AppConstants.spacingLg),
            if (order.status != OrderStatus.completed &&
                order.status != OrderStatus.cancelled)
              PrimaryButton(
                label: 'محاكاة: تقدم الطلب للحالة التالية',
                icon: Icons.fast_forward,
                isOutlined: true,
                onPressed: _advance,
              ),
            const SizedBox(height: AppConstants.spacingSm),
            PrimaryButton(
              label: 'الذهاب إلى طلباتي',
              onPressed: () => Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.orders,
                (route) => false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.bodySecondary),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              style: AppTextStyles.body,
              textAlign: TextAlign.left,
            ),
          ),
        ],
      ),
    );
  }
}

class _TimelineTile extends StatelessWidget {
  final String label;
  final bool done;
  final bool isLast;

  const _TimelineTile({
    required this.label,
    required this.done,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    final color = done ? AppColors.success : context.palette.border;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  color: done ? AppColors.success : context.palette.surface,
                  shape: BoxShape.circle,
                  border: Border.all(color: color, width: 2),
                ),
                child: done
                    ? const Icon(Icons.check, size: 12, color: Colors.white)
                    : null,
              ),
              if (!isLast) Expanded(child: Container(width: 2, color: color)),
            ],
          ),
          const SizedBox(width: 12),
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Text(
              label,
              style: done
                  ? AppTextStyles.body.copyWith(fontWeight: FontWeight.w600)
                  : AppTextStyles.bodySecondary,
            ),
          ),
        ],
      ),
    );
  }
}
