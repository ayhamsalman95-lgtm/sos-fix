import 'package:flutter/material.dart';

import '../models/service_model.dart';

/// All service categories offered on SOS FIX (mock/local data).
final List<ServiceModel> mockServices = [
  // ---- Popular services ----
  const ServiceModel(
    id: 'electricity',
    nameAr: 'كهرباء',
    icon: Icons.electrical_services,
    isPopular: true,
    keywords: ['كهرباء', 'قاطع', 'كهربائي', 'سلك', 'انقطاع التيار'],
  ),
  const ServiceModel(
    id: 'plumbing',
    nameAr: 'سباكة',
    icon: Icons.plumbing,
    isPopular: true,
    keywords: ['ماء', 'تسرب', 'حنفية', 'سباك', 'مواسير', 'صرف'],
  ),
  const ServiceModel(
    id: 'ac',
    nameAr: 'تكييف وتبريد',
    icon: Icons.ac_unit,
    isPopular: true,
    keywords: ['مكيف', 'تبريد', 'لا يبرد', 'تكييف', 'فريون'],
  ),
  const ServiceModel(
    id: 'locks',
    nameAr: 'أقفال ومفاتيح',
    icon: Icons.vpn_key,
    isPopular: true,
    keywords: ['باب', 'قفل', 'مفتاح', 'أقفال'],
  ),
  const ServiceModel(
    id: 'cars',
    nameAr: 'سيارات',
    icon: Icons.directions_car,
    isPopular: true,
    keywords: ['سيارة', 'بطارية', 'إطار', 'موتور'],
  ),
  const ServiceModel(
    id: 'general_maintenance',
    nameAr: 'صيانة عامة',
    icon: Icons.build,
    isPopular: true,
    keywords: ['صيانة', 'إصلاح', 'عطل'],
  ),
  const ServiceModel(
    id: 'carpentry',
    nameAr: 'نجارة',
    icon: Icons.carpenter,
    isPopular: true,
    keywords: ['نجار', 'خشب', 'باب خشب'],
  ),
  const ServiceModel(
    id: 'glass_aluminum',
    nameAr: 'زجاج وألمنيوم',
    icon: Icons.window,
    isPopular: true,
    keywords: ['زجاج', 'ألمنيوم', 'كسر زجاج'],
  ),

  // ---- Additional services ----
  const ServiceModel(
    id: 'washing_machines',
    nameAr: 'غسالات',
    icon: Icons.local_laundry_service,
    keywords: ['غسالة', 'غسيل'],
  ),
  const ServiceModel(
    id: 'refrigerators',
    nameAr: 'ثلاجات',
    icon: Icons.kitchen,
    keywords: ['ثلاجة', 'تبريد الثلاجة'],
  ),
  const ServiceModel(
    id: 'ovens',
    nameAr: 'أفران',
    icon: Icons.microwave,
    keywords: ['فرن', 'طباخ'],
  ),
  const ServiceModel(
    id: 'water_heaters',
    nameAr: 'سخانات مياه',
    icon: Icons.hot_tub,
    keywords: ['سخان', 'ماء ساخن'],
  ),
  const ServiceModel(
    id: 'water_pumps',
    nameAr: 'مضخات مياه',
    icon: Icons.water_damage,
    keywords: ['مضخة', 'طلمبة'],
  ),
  const ServiceModel(
    id: 'generators',
    nameAr: 'مولدات',
    icon: Icons.bolt,
    keywords: ['مولد', 'كهرباء احتياطي'],
  ),
  const ServiceModel(
    id: 'blacksmithing',
    nameAr: 'حدادة',
    icon: Icons.hardware,
    keywords: ['حداد', 'حديد'],
  ),
  const ServiceModel(
    id: 'aluminum',
    nameAr: 'ألمنيوم',
    icon: Icons.view_column,
    keywords: ['ألمنيوم'],
  ),
  const ServiceModel(
    id: 'painting',
    nameAr: 'دهان',
    icon: Icons.format_paint,
    keywords: ['دهان', 'طلاء', 'صبغ'],
  ),
  const ServiceModel(
    id: 'gypsum_decor',
    nameAr: 'جبس وديكور',
    icon: Icons.dashboard_customize,
    keywords: ['جبس', 'ديكور'],
  ),
  const ServiceModel(
    id: 'furniture_install',
    nameAr: 'تركيب أثاث',
    icon: Icons.chair_alt,
    keywords: ['تركيب أثاث', 'تجميع'],
  ),
  const ServiceModel(
    id: 'doors_locks',
    nameAr: 'أبواب وأقفال',
    icon: Icons.door_front_door,
    keywords: ['باب', 'أقفال أبواب'],
  ),
  const ServiceModel(
    id: 'furniture_repair',
    nameAr: 'إصلاح أثاث',
    icon: Icons.build_circle,
    keywords: ['إصلاح أثاث', 'كرسي'],
  ),
  const ServiceModel(
    id: 'mobile_mechanic',
    nameAr: 'ميكانيكي متنقل',
    icon: Icons.car_repair,
    keywords: ['ميكانيكي', 'عطل سيارة'],
  ),
  const ServiceModel(
    id: 'car_electrician',
    nameAr: 'كهربائي سيارات',
    icon: Icons.electric_car,
    keywords: ['كهرباء سيارة'],
  ),
  const ServiceModel(
    id: 'battery_change',
    nameAr: 'تبديل بطارية',
    icon: Icons.battery_charging_full,
    keywords: ['بطارية فارغة'],
  ),
  const ServiceModel(
    id: 'tire_change',
    nameAr: 'تبديل إطار',
    icon: Icons.tire_repair,
    keywords: ['إطار بنشر', 'دولاب'],
  ),
  const ServiceModel(
    id: 'car_towing',
    nameAr: 'سحب سيارات',
    icon: Icons.local_shipping,
    keywords: ['سحب', 'ونش'],
  ),
  const ServiceModel(
    id: 'car_unlock',
    nameAr: 'فتح سيارة',
    icon: Icons.no_encryption,
    keywords: ['فتح سيارة', 'نسيت المفتاح'],
  ),
  const ServiceModel(
    id: 'oil_change',
    nameAr: 'تغيير زيت',
    icon: Icons.oil_barrel,
    keywords: ['زيت', 'تغيير زيت'],
  ),
  const ServiceModel(
    id: 'car_ac',
    nameAr: 'تكييف سيارات',
    icon: Icons.ac_unit_outlined,
    keywords: ['مكيف سيارة'],
  ),
  const ServiceModel(
    id: 'cleaning',
    nameAr: 'تنظيف',
    icon: Icons.cleaning_services,
    keywords: ['تنظيف', 'نظافة'],
  ),
  const ServiceModel(
    id: 'pest_control',
    nameAr: 'مكافحة حشرات',
    icon: Icons.pest_control,
    keywords: ['حشرات', 'رش'],
  ),
  const ServiceModel(
    id: 'tank_cleaning',
    nameAr: 'تنظيف خزانات',
    icon: Icons.propane_tank,
    keywords: ['خزان', 'تنظيف خزان'],
  ),
  const ServiceModel(
    id: 'furniture_moving',
    nameAr: 'نقل أثاث',
    icon: Icons.local_shipping_outlined,
    keywords: ['نقل عفش', 'نقل أثاث'],
  ),
  const ServiceModel(
    id: 'gardens',
    nameAr: 'حدائق',
    icon: Icons.grass,
    keywords: ['حديقة', 'تنسيق زراعي'],
  ),
  const ServiceModel(
    id: 'phone_maintenance',
    nameAr: 'صيانة هواتف',
    icon: Icons.phone_iphone,
    keywords: ['جوال', 'موبايل'],
  ),
  const ServiceModel(
    id: 'computer_maintenance',
    nameAr: 'صيانة كمبيوتر',
    icon: Icons.computer,
    keywords: ['كمبيوتر', 'لابتوب'],
  ),
  const ServiceModel(
    id: 'networks_internet',
    nameAr: 'شبكات وإنترنت',
    icon: Icons.wifi,
    keywords: ['واي فاي', 'شبكة', 'انترنت'],
  ),
  const ServiceModel(
    id: 'security_cameras',
    nameAr: 'كاميرات مراقبة',
    icon: Icons.videocam,
    keywords: ['كاميرا', 'مراقبة'],
  ),
  const ServiceModel(
    id: 'satellite',
    nameAr: 'ستالايت',
    icon: Icons.satellite_alt,
    keywords: ['ستالايت', 'رسيفر', 'دش'],
  ),
];

List<ServiceModel> get popularServices =>
    mockServices.where((s) => s.isPopular).toList();

List<ServiceModel> get additionalServices =>
    mockServices.where((s) => !s.isPopular).toList();

ServiceModel? findServiceById(String id) {
  for (final s in mockServices) {
    if (s.id == id) return s;
  }
  return null;
}
