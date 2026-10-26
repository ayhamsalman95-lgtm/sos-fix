/// Represents a technician / service provider.
class TechnicianModel {
  final String id;
  final String name;
  final String profession;

  /// Primary service category id (links to ServiceModel.id).
  final String primaryServiceId;

  /// All service ids this technician can handle.
  final List<String> serviceIds;

  final double rating;
  final int completedJobs;
  final double distanceKm;
  final bool verified;
  final bool available;
  final int experienceYears;
  final String description;

  /// Short initials or emoji used instead of a real photo (no network images).
  final String avatarLabel;

  const TechnicianModel({
    required this.id,
    required this.name,
    required this.profession,
    required this.primaryServiceId,
    required this.serviceIds,
    required this.rating,
    required this.completedJobs,
    required this.distanceKm,
    required this.verified,
    required this.available,
    required this.experienceYears,
    required this.description,
    required this.avatarLabel,
  });
}
