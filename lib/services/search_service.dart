import '../data/mock_services.dart';
import '../models/service_model.dart';

/// A simple, fully local keyword-matching search.
///
/// This is intentionally NOT AI / NLP based, per the product requirements.
/// It matches the typed query against each service's Arabic name and its
/// keyword list using plain substring matching in both directions, e.g.
/// "لا يبرد" -> تكييف وتبريد, "حنفية" -> سباكة, "قاطع" -> كهرباء.
class SearchService {
  static List<ServiceModel> search(String rawQuery) {
    final query = rawQuery.trim();
    if (query.isEmpty) return [];

    final results = <ServiceModel>[];

    for (final service in mockServices) {
      final matchesName =
          service.nameAr.contains(query) || query.contains(service.nameAr);

      final matchesKeyword = service.keywords.any(
        (keyword) => keyword.contains(query) || query.contains(keyword),
      );

      if (matchesName || matchesKeyword) {
        results.add(service);
      }
    }

    return results;
  }
}
