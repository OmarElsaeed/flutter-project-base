import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

/// Primary call-to-action button with a built-in loading state. Styling comes
/// from the [ElevatedButton] theme, so this widget only owns layout + the
/// loading spinner.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      // Disable while loading so the action can't be triggered twice.
      onPressed: isLoading ? null : onPressed,
      child: isLoading
          ? const SizedBox(
              height: AppSpacing.iconMd,
              width: AppSpacing.iconMd,
              child: CircularProgressIndicator(
                strokeWidth: AppSpacing.stroke,
                color: AppColors.white,
              ),
            )
          : Text(label),
    );
  }
}
