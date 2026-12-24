import '../models/technician_model.dart';

/// Pure validation helpers shared by route guards and forms.
///
/// Messages are in Arabic to match the app's interface. Rules here are
/// deliberately country-neutral because the target market is not confirmed.

/// Converts Arabic-Indic (٠-٩) and Persian (۰-۹) digits to ASCII digits.
String toAsciiDigits(String input) {
  const arabicDigits = '٠١٢٣٤٥٦٧٨٩';
  const persianDigits = '۰۱۲۳۴۵۶۷۸۹';
  final buffer = StringBuffer();
  for (final char in input.split('')) {
    final arabicIndex = arabicDigits.indexOf(char);
    final persianIndex = persianDigits.indexOf(char);
    if (arabicIndex >= 0) {
      buffer.write(arabicIndex);
    } else if (persianIndex >= 0) {
      buffer.write(persianIndex);
    } else {
      buffer.write(char);
    }
  }
  return buffer.toString();
}

/// Removes spaces, dashes and brackets, and converts digits to ASCII.
String normalizePhone(String input) {
  return toAsciiDigits(input).replaceAll(RegExp(r'[\s\-()]'), '');
}

/// Returns an Arabic error message, or null when [value] is a valid phone
/// number: 9 to 15 digits with an optional leading '+'.
String? validatePhone(String? value) {
  final phone = normalizePhone(value ?? '');
  if (phone.isEmpty) return 'الرجاء إدخال رقم الجوال';
  if (!RegExp(r'^\+?[0-9]{9,15}$').hasMatch(phone)) {
    return 'أدخل رقم جوال صحيحاً (من 9 إلى 15 رقماً)';
  }
  return null;
}

/// Returns [emptyMessage] when [value] is blank, [shortMessage] when it is
/// shorter than [minLength] after trimming, and null otherwise.
String? validateRequiredText(
  String? value, {
  required String emptyMessage,
  required String shortMessage,
  int minLength = 2,
}) {
  final text = (value ?? '').trim();
  if (text.isEmpty) return emptyMessage;
  if (text.length < minLength) return shortMessage;
  return null;
}

/// True when [technician] exists and lists [serviceId] among its services.
bool technicianProvidesService(TechnicianModel? technician, String serviceId) {
  return technician != null && technician.serviceIds.contains(serviceId);
}
