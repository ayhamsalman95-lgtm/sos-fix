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
          padding: const EdgeInsets.fromLTRB(AppConstants.spacingMd, 14, AppConstants.spacingMd, 28),
          children: [
            const _TopBar(),
            const SizedBox(height: 26),
            Text(
              AppConstants.homeHeading,
              style: AppTextStyles.heading1.copyWith(fontSize: 27, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            Text(AppConstants.slogan, style: AppTextStyles.slogan.copyWith(color: context.palette.textSecondary)),
            const SizedBox(height: 20),
            AppSearchField(
              hint: AppConstants.searchHint,
              readOnly: true,
              onTap: () => Navigator.pushNamed(context, AppRoutes.allServices),
            ),
            const SizedBox(height: 18),
            _EmergencyCard(onPressed: () => Navigator.pushNamed(context, AppRoutes.sos)),
            const SizedBox(height: 28),
            SectionHeader(
              title: AppConstants.quickServices,
              actionLabel: 'عرض الكل',
              onActionTap: () => Navigator.pushNamed(context, AppRoutes.allServices),
            ),
            const SizedBox(height: 14),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: popular.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 0.7,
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
            const SizedBox(height: 30),
            const SectionHeader(title: AppConstants.nearbyTechnicians),
            const SizedBox(height: 14),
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
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.brand, AppColors.primary],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.brand.withValues(alpha: 0.22),
                blurRadius: 16,
                offset: const Offset(0, 7),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: const Text('F', style: TextStyle(color: Colors.white, fontSize: 29, fontWeight: FontWeight.w900)),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('FIXIO', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 19, letterSpacing: 1.1, color: context.palette.textPrimary)),
            Text('خدماتك أقرب مما تتوقع', style: TextStyle(fontSize: 11, color: context.palette.textSecondary)),
          ],
        ),
        const Spacer(),
        _HeaderAction(icon: Icons.notifications_none_rounded, tooltip: 'الإشعارات', onPressed: () {}),
        const SizedBox(width: 4),
        _HeaderAction(
          icon: Icons.person_outline_rounded,
          tooltip: 'حسابي',
          onPressed: () => Navigator.pushNamed(context, AppRoutes.profile),
        ),
      ],
    );
  }
}

class _HeaderAction extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  const _HeaderAction({required this.icon, required this.tooltip, required this.onPressed});

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: context.palette.surface,
      borderRadius: BorderRadius.circular(15),
      border: Border.all(color: context.palette.border),
    ),
    child: IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      icon: Icon(icon, color: context.palette.textPrimary, size: 21),
    ),
  );
}

class _EmergencyCard extends StatelessWidget {
  final VoidCallback onPressed;

  const _EmergencyCard({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFF16A36A), Color(0xFF0E7A52), Color(0xFF095C3E)],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: AppColors.primary.withValues(alpha: 0.22), blurRadius: 22, offset: const Offset(0, 10)),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.16), borderRadius: BorderRadius.circular(18)),
            alignment: Alignment.center,
            child: const Icon(Icons.handyman_rounded, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('تحتاج فني الآن؟', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800)),
                SizedBox(height: 5),
                Text('أرسل طلبك العاجل للوصول إلى المساعدة المناسبة.', style: TextStyle(color: Color(0xFFE1F5EA), fontSize: 12, height: 1.5)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            child: InkWell(
              onTap: onPressed,
              borderRadius: BorderRadius.circular(14),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 13, vertical: 11),
                child: Text('اطلب الآن', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w800, fontSize: 12)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
