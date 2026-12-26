import 'package:flutter/material.dart';

import '../../services/mock_repository.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_palette.dart';
import '../../theme/app_text_styles.dart';
import '../../utils/constants.dart';
import '../../utils/routes.dart';
import '../../utils/validators.dart';
import '../../widgets/primary_button.dart';

/// Form used to submit a new service request, optionally pre-scoped
/// to a specific technician and/or flagged as an emergency (SOS) request.
class ServiceRequestScreen extends StatefulWidget {
  final ServiceRequestArgs args;

  const ServiceRequestScreen({super.key, required this.args});

  @override
  State<ServiceRequestScreen> createState() => _ServiceRequestScreenState();
}

class _ServiceRequestScreenState extends State<ServiceRequestScreen> {
  final _formKey = GlobalKey<FormState>();

  late String _selectedServiceId;
  final _problemController = TextEditingController();
  final _nameController = TextEditingController(text: 'أنت');
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _timeController = TextEditingController(text: 'في أقرب وقت ممكن');
  final _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selectedServiceId = widget.args.serviceId;
  }

  @override
  void dispose() {
    _problemController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _timeController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  /// Returns an Arabic message when the pre-selected technician does not
  /// provide [serviceId], otherwise null. Used by the form and by [_submit].
  String? _technicianServiceMessage(String? serviceId) {
    final technicianId = widget.args.technicianId;
    if (technicianId == null) return null;
    final technician = MockRepository.instance.getTechnicianById(technicianId);
    return technicianProvidesService(technician, serviceId ?? '')
        ? null
        : 'الفني المختار لا يقدم هذه الخدمة، يرجى اختيار خدمة أخرى.';
  }

  void _submit() {
    final isFormValid = _formKey.currentState?.validate() ?? false;
    if (!isFormValid) return;

    // Defensive re-check: never create a request for an inconsistent pair,
    // even if the form validators were bypassed.
    if (_technicianServiceMessage(_selectedServiceId) != null) return;
    if (MockRepository.instance.getServiceById(_selectedServiceId) == null) {
      return;
    }

    final order = MockRepository.instance.submitOrder(
      serviceId: _selectedServiceId,
      technicianId: widget.args.technicianId,
      customerName: _nameController.text.trim(),
      phone: normalizePhone(_phoneController.text),
      address: _addressController.text.trim(),
      preferredTime: _timeController.text.trim(),
      problemDescription: _problemController.text.trim(),
      notes: _notesController.text.trim(),
      isEmergency: widget.args.isEmergency,
    );

    Navigator.pushReplacementNamed(
      context,
      AppRoutes.requestStatus,
      arguments: RequestStatusArgs(orderId: order.id, justSubmitted: true),
    );
  }

  @override
  Widget build(BuildContext context) {
    final repo = MockRepository.instance;
    final services = repo.getAllServices();

    return Scaffold(
      appBar: AppBar(title: const Text('طلب خدمة')),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(AppConstants.spacingMd),
            children: [
              if (widget.args.isEmergency)
                Container(
                  margin: const EdgeInsets.only(bottom: AppConstants.spacingMd),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.sos.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.sos.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.warning_amber_rounded, color: AppColors.sos),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'طلب طارئ - سيتم إعطاؤه أولوية في الاستجابة',
                          style: TextStyle(
                            color: context.palette.sosText,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              Text('نوع الخدمة', style: AppTextStyles.heading3),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: _selectedServiceId,
                items: services
                    .map(
                      (s) =>
                          DropdownMenuItem(value: s.id, child: Text(s.nameAr)),
                    )
                    .toList(),
                validator: _technicianServiceMessage,
                onChanged: (value) {
                  if (value != null) setState(() => _selectedServiceId = value);
                },
              ),
              const SizedBox(height: AppConstants.spacingMd),

              _Label('وصف المشكلة'),
              TextFormField(
                controller: _problemController,
                maxLines: 3,
                textAlign: TextAlign.right,
                decoration: const InputDecoration(
                  hintText: 'اشرح المشكلة بإيجاز...',
                ),
                validator: (v) => validateRequiredText(
                  v,
                  emptyMessage: 'الرجاء وصف المشكلة',
                  shortMessage: 'يرجى كتابة وصف أوضح للمشكلة',
                  minLength: 5,
                ),
              ),
              const SizedBox(height: AppConstants.spacingMd),

              _Label('اسم العميل'),
              TextFormField(
                controller: _nameController,
                textAlign: TextAlign.right,
                decoration: const InputDecoration(hintText: 'اسمك الكامل'),
                validator: (v) => validateRequiredText(
                  v,
                  emptyMessage: 'الرجاء إدخال الاسم',
                  shortMessage: 'الاسم قصير جداً',
                  minLength: 2,
                ),
              ),
              const SizedBox(height: AppConstants.spacingMd),

              _Label('رقم الجوال'),
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                textAlign: TextAlign.right,
                decoration: const InputDecoration(hintText: '05xxxxxxxx'),
                validator: validatePhone,
              ),
              const SizedBox(height: AppConstants.spacingMd),

              _Label('العنوان'),
              TextFormField(
                controller: _addressController,
                textAlign: TextAlign.right,
                decoration: const InputDecoration(hintText: 'الحي، المدينة'),
                validator: (v) => validateRequiredText(
                  v,
                  emptyMessage: 'الرجاء إدخال العنوان',
                  shortMessage: 'يرجى إدخال عنوان أوضح (الحي والمدينة)',
                  minLength: 5,
                ),
              ),
              const SizedBox(height: AppConstants.spacingMd),

              _Label('الوقت المفضل'),
              TextFormField(
                controller: _timeController,
                textAlign: TextAlign.right,
              ),
              const SizedBox(height: AppConstants.spacingMd),

              _Label('ملاحظات إضافية (اختياري)'),
              TextFormField(
                controller: _notesController,
                maxLines: 2,
                textAlign: TextAlign.right,
              ),
              const SizedBox(height: AppConstants.spacingLg),

              PrimaryButton(
                label: 'إرسال الطلب',
                icon: Icons.send,
                isDanger: widget.args.isEmergency,
                onPressed: _submit,
              ),
              const SizedBox(height: AppConstants.spacingLg),
            ],
          ),
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: AppTextStyles.heading3),
    );
  }
}
