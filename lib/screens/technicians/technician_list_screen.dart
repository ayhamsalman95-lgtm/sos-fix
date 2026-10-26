import 'package:flutter/material.dart';
import '../../services/mock_repository.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../utils/constants.dart';
import '../../utils/routes.dart';
import '../../widgets/technician_card.dart';

/// Lists technicians who offer a specific [serviceId].
class TechnicianListScreen extends StatelessWidget {
  final String serviceId;

  const TechnicianListScreen({
    super.key,
    required this.serviceId,
  });

  @override
  Widget build(BuildContext context) {
    final repo = MockRepository.instance;
    final service = repo.getServiceById(serviceId);
    final technicians = repo.getTechniciansByService(serviceId);

    final serviceName = service?.nameAr ?? 'الفنيون';

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          serviceName,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: technicians.isEmpty
            ? const Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Text(
                    'لا يوجد فنيون متاحون لهذه الخدمة حالياً',
                    style: AppTextStyles.bodySecondary,
                    textAlign: TextAlign.center,
                  ),
                ),
              )
            : ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppConstants.spacingMd,
                  16,
                  AppConstants.spacingMd,
                  100,
                ),
                children: [
                  Text(
                    'فنيون ${serviceName}',
                    style: AppTextStyles.heading1,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '${technicians.length} فني متاح لخدمتك',
                    style: AppTextStyles.bodySecondary,
                  ),
                  const SizedBox(height: 18),
                  ...technicians.map(
                    (technician) => Padding(
                      padding: const EdgeInsets.only(
                        bottom: AppConstants.spacingSm,
                      ),
                      child: TechnicianCard(
                        technician: technician,
                        onTap: () => Navigator.pushNamed(
                          context,
                          AppRoutes.technicianProfile,
                          arguments: technician.id,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.sos,
        onPressed: () => Navigator.pushNamed(
          context,
          AppRoutes.serviceRequest,
          arguments: ServiceRequestArgs(
            serviceId: serviceId,
          ),
        ),
        icon: const Icon(
          Icons.flash_on,
          color: Colors.white,
        ),
        label: const Text(
          'طلب سريع',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}