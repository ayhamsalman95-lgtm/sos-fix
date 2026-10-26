/// Represents a customer review for a technician.
class ReviewModel {
  final String id;
  final String technicianId;
  final String customerName;
  final double rating;
  final String comment;
  final DateTime date;

  const ReviewModel({
    required this.id,
    required this.technicianId,
    required this.customerName,
    required this.rating,
    required this.comment,
    required this.date,
  });
}
