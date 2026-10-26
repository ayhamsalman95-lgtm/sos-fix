import 'package:flutter/material.dart';

/// Represents a single service category (e.g. كهرباء, سباكة).
class ServiceModel {
  final String id;
  final String nameAr;
  final IconData icon;
  final bool isPopular;

  /// Keywords used by the local search engine to match this service
  /// (e.g. "مكيف", "تبريد", "لا يبرد" -> تكييف وتبريد).
  final List<String> keywords;

  const ServiceModel({
    required this.id,
    required this.nameAr,
    required this.icon,
    this.isPopular = false,
    this.keywords = const [],
  });
}
