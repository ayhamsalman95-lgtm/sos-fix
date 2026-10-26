import 'package:flutter/material.dart';
import '../../models/service_model.dart';
import '../../services/mock_repository.dart';
import '../../services/search_service.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../utils/constants.dart';
import '../../utils/routes.dart';
import '../../widgets/search_field.dart';
import '../../widgets/section_header.dart';
import '../../widgets/service_card.dart';

class AllServicesScreen extends StatefulWidget {
  const AllServicesScreen({super.key});

  @override
  State<AllServicesScreen> createState() => _AllServicesScreenState();
}

class _AllServicesScreenState extends State<AllServicesScreen> {
  final TextEditingController _controller = TextEditingController();
  List<ServiceModel>? _searchResults;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    setState(() {
      _searchResults =
          value.trim().isEmpty ? null : SearchService.search(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    final repo = MockRepository.instance;
    final popular = repo.getPopularServices();
    final additional = repo.getAdditionalServices();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'الخدمات',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppConstants.spacingMd,
            16,
            AppConstants.spacingMd,
            24,
          ),
          children: [
            Text(
              'ماذا تحتاج؟',
              style: AppTextStyles.heading1,
            ),
            const SizedBox(height: 4),
            Text(
              'اختر الخدمة التي تحتاجها وسنساعدك في الوصول إلى فني.',
              style: AppTextStyles.body,
            ),
            const SizedBox(height: 18),

            AppSearchField(
              hint: AppConstants.searchHint,
              controller: _controller,
              onChanged: _onSearchChanged,
            ),

            const SizedBox(height: 24),

            if (_searchResults != null) ...[
              Text(
                'نتائج البحث',
                style: AppTextStyles.heading3,
              ),
              const SizedBox(height: 12),
              if (_searchResults!.isEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: const Center(
                    child: Text('لا توجد نتائج مطابقة'),
                  ),
                )
              else
                _ServiceGrid(services: _searchResults!),
            ] else ...[
              const SectionHeader(
                title: AppConstants.quickServices,
              ),
              const SizedBox(height: 12),
              _ServiceGrid(services: popular),

              const SizedBox(height: 28),

              const SectionHeader(
                title: 'خدمات إضافية',
              ),
              const SizedBox(height: 12),
              _ServiceGrid(services: additional),
            ],
          ],
        ),
      ),
    );
  }
}

class _ServiceGrid extends StatelessWidget {
  final List<ServiceModel> services;

  const _ServiceGrid({
    required this.services,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: services.length,
      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 0.82,
      ),
      itemBuilder: (context, index) {
        final service = services[index];

        return ServiceCard(
          service: service,
          onTap: () => Navigator.pushNamed(
            context,
            AppRoutes.technicianList,
            arguments: service.id,
          ),
        );
      },
    );
  }
}