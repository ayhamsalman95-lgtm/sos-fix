import 'package:flutter/material.dart';

/// Central brand color palette for SOS FIX.
/// Deep blue = trust / professionalism, Orange-red = urgency (SOS).
class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF0B3D91); // deep trustworthy blue
  static const Color primaryDark = Color(0xFF062A66);
  static const Color primaryLight = Color(0xFF3B6BC4);

  static const Color sos = Color(0xFFE63946); // urgent red
  static const Color sosDark = Color(0xFFC1272D);
  static const Color accent = Color(0xFFFF8A00); // warm accent / CTA highlights

  static const Color background = Color(0xFFF6F7FB);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFE3E6ED);

  static const Color textPrimary = Color(0xFF1A1D29);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  static const Color success = Color(0xFF2BA84A);
  static const Color warning = Color(0xFFF2A93B);
  static const Color danger = Color(0xFFE63946);
  static const Color verifiedBadge = Color(0xFF1E88E5);

  // Status colors used by OrderStatusBadge
  static const Color statusNew = Color(0xFF6B7280);
  static const Color statusAccepted = Color(0xFF3B6BC4);
  static const Color statusOnTheWay = Color(0xFFF2A93B);
  static const Color statusArrived = Color(0xFF00897B);
  static const Color statusInProgress = Color(0xFFFF8A00);
  static const Color statusCompleted = Color(0xFF2BA84A);
  static const Color statusCancelled = Color(0xFFE63946);
}
