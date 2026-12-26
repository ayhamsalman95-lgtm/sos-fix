import 'package:flutter/material.dart';

import '../theme/app_palette.dart';

/// A styled search text field used on Home and All Services screens.
class AppSearchField extends StatelessWidget {
  final String hint;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final bool readOnly;
  final TextEditingController? controller;

  const AppSearchField({
    super.key,
    required this.hint,
    this.onChanged,
    this.onTap,
    this.readOnly = false,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      readOnly: readOnly,
      onTap: onTap,
      onChanged: onChanged,
      textAlign: TextAlign.right,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(Icons.search, color: context.palette.textSecondary),
        suffixIcon: Icon(Icons.tune, color: context.palette.textSecondary),
      ),
    );
  }
}
