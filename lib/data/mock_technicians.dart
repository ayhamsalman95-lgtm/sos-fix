import '../models/technician_model.dart';

/// Sample technicians (mock/local data, no backend).
final List<TechnicianModel> mockTechnicians = [
  const TechnicianModel(
    id: 'tech_1',
    name: 'محمد العتيبي',
    profession: 'فني كهرباء',
    primaryServiceId: 'electricity',
    serviceIds: ['electricity', 'generators'],
    rating: 4.8,
    completedJobs: 312,
    distanceKm: 1.2,
    verified: true,
    available: true,
    experienceYears: 8,
    description: 'فني كهرباء معتمد بخبرة تزيد عن 8 سنوات في أعمال الصيانة المنزلية والتجارية، سرعة استجابة عالية.',
    avatarLabel: 'م ع',
  ),
  const TechnicianModel(
    id: 'tech_2',
    name: 'خالد الشمري',
    profession: 'فني سباكة',
    primaryServiceId: 'plumbing',
    serviceIds: ['plumbing', 'water_heaters', 'water_pumps'],
    rating: 4.6,
    completedJobs: 198,
    distanceKm: 2.5,
    verified: true,
    available: true,
    experienceYears: 6,
    description: 'متخصص في إصلاح تسربات المياه وتركيب السخانات والمضخات بجودة عالية وضمان على العمل.',
    avatarLabel: 'خ ش',
  ),
  const TechnicianModel(
    id: 'tech_3',
    name: 'عبدالله الحربي',
    profession: 'فني تكييف',
    primaryServiceId: 'ac',
    serviceIds: ['ac', 'car_ac'],
    rating: 4.9,
    completedJobs: 421,
    distanceKm: 0.8,
    verified: true,
    available: true,
    experienceYears: 10,
    description: 'خبرة طويلة في صيانة وتركيب المكيفات المركزية والسبليت، تشخيص دقيق وسريع للأعطال.',
    avatarLabel: 'ع ح',
  ),
  const TechnicianModel(
    id: 'tech_4',
    name: 'سعيد المطيري',
    profession: 'فني أقفال ومفاتيح',
    primaryServiceId: 'locks',
    serviceIds: ['locks', 'doors_locks', 'car_unlock'],
    rating: 4.5,
    completedJobs: 156,
    distanceKm: 3.1,
    verified: false,
    available: true,
    experienceYears: 4,
    description: 'فتح الأقفال بدون تلف، تركيب أقفال إلكترونية وتقليدية لجميع أنواع الأبواب.',
    avatarLabel: 'س م',
  ),
  const TechnicianModel(
    id: 'tech_5',
    name: 'فهد الدوسري',
    profession: 'ميكانيكي سيارات',
    primaryServiceId: 'cars',
    serviceIds: [
      'cars',
      'mobile_mechanic',
      'battery_change',
      'tire_change',
      'car_towing',
      'oil_change',
    ],
    rating: 4.7,
    completedJobs: 289,
    distanceKm: 1.9,
    verified: true,
    available: false,
    experienceYears: 12,
    description: 'خدمة ميكانيكي متنقل تصل إليك أينما كنت، تبديل بطاريات وإطارات وسحب سيارات.',
    avatarLabel: 'ف د',
  ),
  const TechnicianModel(
    id: 'tech_6',
    name: 'ناصر القحطاني',
    profession: 'فني صيانة عامة',
    primaryServiceId: 'general_maintenance',
    serviceIds: ['general_maintenance', 'painting', 'gypsum_decor'],
    rating: 4.4,
    completedJobs: 97,
    distanceKm: 4.2,
    verified: true,
    available: true,
    experienceYears: 5,
    description:
        'يقدم خدمات صيانة منزلية شاملة تشمل الدهان والجبس وإصلاحات متنوعة.',
    avatarLabel: 'ن ق',
  ),
  const TechnicianModel(
    id: 'tech_7',
    name: 'ياسر الغامدي',
    profession: 'نجار',
    primaryServiceId: 'carpentry',
    serviceIds: ['carpentry', 'furniture_install', 'furniture_repair'],
    rating: 4.6,
    completedJobs: 143,
    distanceKm: 2.0,
    verified: true,
    available: true,
    experienceYears: 9,
    description:
        'تفصيل وتركيب وإصلاح جميع أنواع الأثاث الخشبي بجودة واحترافية عالية.',
    avatarLabel: 'ي غ',
  ),
  const TechnicianModel(
    id: 'tech_8',
    name: 'تركي العنزي',
    profession: 'فني زجاج وألمنيوم',
    primaryServiceId: 'glass_aluminum',
    serviceIds: ['glass_aluminum', 'aluminum'],
    rating: 4.3,
    completedJobs: 76,
    distanceKm: 5.0,
    verified: false,
    available: true,
    experienceYears: 3,
    description:
        'تركيب وإصلاح الزجاج والألمنيوم للنوافذ والواجهات بأسعار مناسبة.',
    avatarLabel: 'ت ع',
  ),
];

List<TechnicianModel> getTechniciansForService(String serviceId) {
  return mockTechnicians.where((t) => t.serviceIds.contains(serviceId)).toList()
    ..sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
}

TechnicianModel? findTechnicianById(String id) {
  for (final t in mockTechnicians) {
    if (t.id == id) return t;
  }
  return null;
}
