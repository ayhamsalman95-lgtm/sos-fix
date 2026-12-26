import 'package:flutter/material.dart';

import '../../services/mock_repository.dart';
import '../../theme/app_palette.dart';
import '../../theme/app_text_styles.dart';
import '../../utils/constants.dart';
import '../../utils/routes.dart';
import '../../widgets/app_bottom_nav.dart';
import '../../widgets/order_status_badge.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = MockRepository.instance;
    final orders = repo.getOrders();

    return Scaffold(
      appBar: AppBar(title: const Text('طلباتي')),
      bottomNavigationBar: const AppBottomNav(currentIndex: 1),
      body: SafeArea(
        child: orders.isEmpty
            ? const Center(
                child: Text(
                  'لا توجد طلبات حتى الآن',
                  style: AppTextStyles.bodySecondary,
                ),
              )
            : ListView.separated(
                padding: const EdgeInsets.all(AppConstants.spacingMd),
                itemCount: orders.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: AppConstants.spacingSm),
                itemBuilder: (context, index) {
                  final order = orders[index];
                  final service = repo.getServiceById(order.serviceId);
                  return InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => Navigator.pushNamed(
                      context,
                      AppRoutes.requestStatus,
                      arguments: RequestStatusArgs(orderId: order.id),
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: context.palette.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: context.palette.border),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  order.requestNumber,
                                  style: AppTextStyles.heading3,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  service?.nameAr ?? '-',
                                  style: AppTextStyles.bodySecondary,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  order.problemDescription,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.caption,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          OrderStatusBadge(status: order.status),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
