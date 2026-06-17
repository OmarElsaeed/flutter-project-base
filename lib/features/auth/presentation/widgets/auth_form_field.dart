import 'package:flutter/material.dart';

import '../../../../core/widgets/app_text_field.dart';

/// Auth-specific wrapper over the shared [AppTextField].
///
/// WHY it lives in the feature (not core): it encodes auth-form UX — taking an
/// [IconData] prefix and sensible defaults for login/register fields — which is
/// not something every screen needs. Shared chrome stays in core; this is the
/// auth flavour of it.
class AuthFormField extends StatelessWidget {
  const AuthFormField({
    super.key,
    required this.controller,
    required this.label,
    this.obscureText = false,
    this.keyboardType,
    this.validator,
    this.textInputAction,
    this.prefixIcon,
    this.onSubmitted,
  });

  final TextEditingController controller;
  final String label;
  final bool obscureText;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final TextInputAction? textInputAction;
  final IconData? prefixIcon;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      controller: controller,
      label: label,
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,
      textInputAction: textInputAction,
      onSubmitted: onSubmitted,
      prefixIcon: prefixIcon == null ? null : Icon(prefixIcon),
    );
  }
}
