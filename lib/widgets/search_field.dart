import 'package:flutter/material.dart';

import '../theme/app_palette.dart';

/// Compact, low-contrast search surface for service discovery.
class AppSearchField extends StatelessWidget {
  final String hint;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final bool readOnly;
  final TextEditingController? controller;

  const AppSearchField({super.key, required this.hint, this.onChanged, this.onTap, this.readOnly = false, this.controller});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return TextField(
      controller: controller,
      readOnly: readOnly,
      onTap: onTap,
      onChanged: onChanged,
      textAlign: TextAlign.right,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(Icons.search_rounded, color: palette.brandForeground, size: 21),
        suffixIcon: Icon(Icons.tune_rounded, color: palette.textSecondary, size: 19),
        fillColor: palette.surface,
        filled: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: palette.border)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: palette.border)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: palette.brandForeground, width: 1.5)),
      ),
    );
  }
}
