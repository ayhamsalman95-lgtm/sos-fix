import 'package:flutter/material.dart';

import '../../models/service_model.dart';
import '../../models/technician_model.dart';
import '../../services/mock_repository.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_palette.dart';
import '../../theme/app_text_styles.dart';
import '../../utils/constants.dart';
import '../../utils/routes.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/rating_stars.dart';

/// Full profile of a single technician, including reviews and actions.
class TechnicianProfileScreen extends StatelessWidget {
  final String technicianId;

  const TechnicianProfileScreen({super.key, required this.technicianId});

  void _showCallDialog(BuildContext context, String name) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('اتصال'),
        content: Text(
          'سيتم الاتصال بـ $name (محاكاة - لا يوجد اتصال حقيقي في هذا الإصدار).',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('حسناً'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final repo = MockRepository.instance;
    final t = repo.getTechnicianById(technicianId);

    if (t == null) {
      return const Scaffold(
        body: Center(child: Text('لم يتم العثور على الفني')),
      );
    }

    final reviews = repo.getReviewsForTechnician(technicianId);
    final List<ServiceModel> services = t.serviceIds
        .map((id) => repo.getServiceById(id))
        .whereType<ServiceModel>()
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text(t.name)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppConstants.spacingMd),
          children: [
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 44,
                    backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                    child: Text(
                      t.avatarLabel,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: context.palette.brandForeground,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(t.name, style: AppTextStyles.heading2),
                      if (t.verified) ...[
                        const SizedBox(width: 6),
                        const Icon(
                          Icons.verified,
                          color: AppColors.verifiedBadge,
                          size: 20,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(t.profession, style: AppTextStyles.bodySecondary),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      RatingStars(rating: t.rating, size: 18),
                      const SizedBox(width: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color:
                              (t.available
                                      ? AppColors.success
                                      : context.palette.textSecondary)
                                  .withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          t.available ? 'متاح الآن' : 'غير متاح حالياً',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: t.available
                                ? context.palette.successText
                                : context.palette.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppConstants.spacingLg),
            _StatsRow(t: t),
            const SizedBox(height: AppConstants.spacingLg),
            Text('نبذة', style: AppTextStyles.heading3),
            const SizedBox(height: 8),
            Text(t.description, style: AppTextStyles.body),
            const SizedBox(height: AppConstants.spacingLg),
            Text('الخدمات المقدمة', style: AppTextStyles.heading3),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: services.map((service) {
                return Chip(
                  label: Text(service.nameAr),
                  backgroundColor: context.palette.background,
                  side: BorderSide(color: context.palette.border),
                );
              }).toList(),
            ),
            const SizedBox(height: AppConstants.spacingLg),
            Text(
              'التقييمات (${reviews.length})',
              style: AppTextStyles.heading3,
            ),
            const SizedBox(height: 10),
            if (reviews.isEmpty)
              const Text(
                'لا توجد تقييمات بعد',
                style: AppTextStyles.bodySecondary,
              )
            else
              ...reviews.map(
                (r) => Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: context.palette.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: context.palette.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            r.customerName,
                            style: AppTextStyles.body.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          RatingStars(rating: r.rating, size: 13),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(r.comment, style: AppTextStyles.bodySecondary),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spacingMd),
          child: Row(
            children: [
              Expanded(
                child: PrimaryButton(
                  label: 'اتصال بالفني',
                  icon: Icons.call_outlined,
                  isOutlined: true,
                  onPressed: () => _showCallDialog(context, t.name),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: PrimaryButton(
                  label: 'مراسلة الفني',
                  icon: Icons.chat_bubble_outline,
                  isOutlined: true,
                  onPressed: () {
                    final thread = repo.getOrCreateThreadForTechnician(t.id);
                    Navigator.pushNamed(
                      context,
                      AppRoutes.chat,
                      arguments: thread.id,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(
          context,
          AppRoutes.serviceRequest,
          arguments: ServiceRequestArgs(
            serviceId: t.primaryServiceId,
            technicianId: t.id,
          ),
        ),
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.send, color: Colors.white),
        label: const Text('طلب خدمة', style: TextStyle(color: Colors.white)),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

class _StatsRow extends StatelessWidget {
  final TechnicianModel t;
  const _StatsRow({required this.t});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: context.palette.background,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          _StatItem(label: 'الخبرة', value: '${t.experienceYears} سنوات'),
          _divider(context),
          _StatItem(label: 'أعمال منجزة', value: '${t.completedJobs}'),
          _divider(context),
          _StatItem(
            label: 'المسافة',
            value: '${t.distanceKm.toStringAsFixed(1)} كم',
          ),
        ],
      ),
    );
  }

  Widget _divider(BuildContext context) =>
      Container(width: 1, height: 34, color: context.palette.border);
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(value, style: AppTextStyles.heading3),
          const SizedBox(height: 2),
          Text(label, style: AppTextStyles.caption),
        ],
      ),
    );
  }
}
