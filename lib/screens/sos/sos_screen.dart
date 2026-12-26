import 'package:flutter/material.dart';

import '../../services/mock_repository.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_palette.dart';
import '../../theme/app_text_styles.dart';
import '../../utils/constants.dart';
import '../../utils/routes.dart';

/// Emergency SOS flow: the customer picks a service and the request
/// is immediately flagged as an emergency/high-priority request.
class SosScreen extends StatelessWidget {
  const SosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final popular = MockRepository.instance.getPopularServices();

    return Scaffold(
      backgroundColor: AppColors.sosDark,
      appBar: AppBar(
        backgroundColor: AppColors.sosDark,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text('طلب طارئ', style: TextStyle(color: Colors.white)),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppConstants.spacingMd,
                vertical: AppConstants.spacingMd,
              ),
              child: Column(
                children: [
                  Text('🚨', style: TextStyle(fontSize: 46)),
                  SizedBox(height: 10),
                  Text(
                    'اختر نوع المشكلة الطارئة',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 6),
                  Text(
                    'سيتم إرسال طلبك بأولوية قصوى لأقرب فني متاح',
                    style: TextStyle(color: Colors.white, fontSize: 13),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppConstants.spacingMd),
                decoration: BoxDecoration(
                  color: context.palette.background,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                ),
                child: GridView.builder(
                  itemCount: popular.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.6,
                  ),
                  itemBuilder: (context, index) {
                    final service = popular[index];
                    return InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => Navigator.pushNamed(
                        context,
                        AppRoutes.serviceRequest,
                        arguments: ServiceRequestArgs(
                          serviceId: service.id,
                          isEmergency: true,
                        ),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          color: context.palette.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: AppColors.sos.withValues(alpha: 0.25),
                          ),
                        ),
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: AppColors.sos.withValues(alpha: 0.1),
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: Icon(
                                service.icon,
                                color: AppColors.sos,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                service.nameAr,
                                style: AppTextStyles.body.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
