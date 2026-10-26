import '../models/review_model.dart';

/// Sample reviews tied to technicians (mock/local data).
final List<ReviewModel> mockReviews = [
  ReviewModel(
    id: 'rev_1',
    technicianId: 'tech_1',
    customerName: 'أحمد سالم',
    rating: 5,
    comment: 'وصل بسرعة وحل المشكلة خلال دقائق، ممتاز جداً.',
    date: DateTime(2026, 8, 12),
  ),
  ReviewModel(
    id: 'rev_2',
    technicianId: 'tech_1',
    customerName: 'منى العلي',
    rating: 4.5,
    comment: 'خدمة جيدة وسعر مناسب، أنصح به.',
    date: DateTime(2026, 8, 2),
  ),
  ReviewModel(
    id: 'rev_3',
    technicianId: 'tech_3',
    customerName: 'بدر الشهري',
    rating: 5,
    comment: 'محترف جداً في تشخيص أعطال التكييف.',
    date: DateTime(2026, 7, 20),
  ),
  ReviewModel(
    id: 'rev_4',
    technicianId: 'tech_2',
    customerName: 'سارة القرني',
    rating: 4,
    comment: 'أصلح التسرب بسرعة، لكن تأخر قليلاً في الوصول.',
    date: DateTime(2026, 8, 5),
  ),
  ReviewModel(
    id: 'rev_5',
    technicianId: 'tech_5',
    customerName: 'عمر الزهراني',
    rating: 5,
    comment: 'سحب السيارة بسرعة قياسية، شكراً لكم.',
    date: DateTime(2026, 6, 30),
  ),
];

List<ReviewModel> getReviewsForTechnician(String technicianId) {
  return mockReviews.where((r) => r.technicianId == technicianId).toList();
}
