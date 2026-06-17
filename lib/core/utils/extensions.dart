import 'package:flutter/material.dart';

/// Small ergonomic extensions shared across features. Kept deliberately tiny —
/// anything feature-specific belongs in that feature, not here.
extension BuildContextX on BuildContext {
  ThemeData get theme => Theme.of(this);

  Size get screenSize => MediaQuery.sizeOf(this);

  /// Replaces any visible snackbar with a new one — handy for one-off feedback.
  void showSnackBar(String message) {
    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

extension StringX on String {
  bool get isBlank => trim().isEmpty;

  String get capitalized =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';
}
