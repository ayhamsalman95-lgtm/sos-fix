import 'package:flutter/material.dart';

import '../../services/mock_repository.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_palette.dart';
import '../../theme/app_text_styles.dart';
import '../../utils/constants.dart';
import '../../utils/routes.dart';
import '../../widgets/app_bottom_nav.dart';
import '../../widgets/search_field.dart';
import '../../widgets/section_header.dart';
import '../../widgets/service_card.dart';
import '../../widgets/technician_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = MockRepository.instance;
    final popular = repo.getPopularServices();
    final nearby = repo.getNearbyTechnicians(limit: 4);

    return Scaffold(
      backgroundColor: context.palette.background,
      bottomNavigationBar: const AppBottomNav(currentIndex: 0),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppConstants.spacingMd,
            12,
            AppConstants.spacingMd,
            24,
          ),
          children: [
            const _TopBar(),
            const SizedBox(height: 20),
            Text(AppConstants.homeHeading, style: AppTextStyles.heading1),
            const SizedBox(height: 4),
            Text(AppConstants.slogan, style: AppTextStyles.slogan),
            const SizedBox(height: 18),
            AppSearchField(
              hint: AppConstants.searchHint,
              readOnly: true,
              onTap: () => Navigator.pushNamed(context, AppRoutes.allServices),
            ),
            const SizedBox(height: 18),
            _EmergencyCard(
              onPressed: () => Navigator.pushNamed(context, AppRoutes.sos),
            ),
            const SizedBox(height: 24),
            SectionHeader(
              title: AppConstants.quickServices,
              actionLabel: 'عرض الكل',
              onActionTap: () =>
                  Navigator.pushNamed(context, AppRoutes.allServices),
            ),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: popular.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.82,
              ),
              itemBuilder: (context, index) {
                final service = popular[index];

                return ServiceCard(
                  service: service,
                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.technicianList,
                    arguments: service.id,
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
            const SectionHeader(title: AppConstants.nearbyTechnicians),
            const SizedBox(height: 12),
            ...nearby.map(
              (technician) => Padding(
                padding: const EdgeInsets.only(bottom: AppConstants.spacingSm),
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
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(13),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.20),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: const Text('🚨', style: TextStyle(fontSize: 20)),
        ),
        const SizedBox(width: 10),
        Text(
          AppConstants.appName,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 19,
            color: context.palette.textPrimary,
          ),
        ),
        const Spacer(),
        IconButton(
          tooltip: 'الإشعارات',
          onPressed: () {},
          icon: Icon(
            Icons.notifications_none_rounded,
            color: context.palette.textPrimary,
          ),
        ),
        IconButton(
          tooltip: 'حسابي',
          onPressed: () => Navigator.pushNamed(context, AppRoutes.profile),
          icon: Icon(
            Icons.account_circle_outlined,
            color: context.palette.textPrimary,
          ),
        ),
      ],
    );
  }
}

class _EmergencyCard extends StatelessWidget {
  final VoidCallback onPressed;

  const _EmergencyCard({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.20),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.16),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Text('🚨', style: TextStyle(fontSize: 25)),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'تحتاج فني الآن؟',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'أرسل طلبك العاجل وسنساعدك في الوصول إلى فني.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            child: InkWell(
              onTap: onPressed,
              borderRadius: BorderRadius.circular(12),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Text(
                  'اطلب الآن',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
