import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_radius.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

enum AppButtonVariant { primary, secondary, ghost }

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final IconData? icon;
  final bool isLoading;
  final bool isFullWidth;

  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.icon,
    this.isLoading = false,
    this.isFullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Color getBgColor() {
      if (onPressed == null) {
        return isDark ? AppColors.surfaceDark : AppColors.surfaceOffLight;
      }
      switch (variant) {
        case AppButtonVariant.primary:
          return AppColors.primary;
        case AppButtonVariant.secondary:
          return AppColors.goal;
        case AppButtonVariant.ghost:
          return Colors.transparent;
      }
    }

    Color getFgColor() {
      if (onPressed == null) {
        return isDark ? AppColors.textFaintDark : AppColors.textFaintLight;
      }
      switch (variant) {
        case AppButtonVariant.primary:
          return Colors.white;
        case AppButtonVariant.secondary:
          return Colors.white;
        case AppButtonVariant.ghost:
          return AppColors.primary;
      }
    }

    final buttonChild = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isLoading) ...[
          SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation(getFgColor()),
            ),
          ),
          const SizedBox(width: AppSpacing.s2),
        ] else if (icon != null) ...[
          Icon(icon, size: 18, color: getFgColor()),
          const SizedBox(width: AppSpacing.s2),
        ],
        Text(
          label,
          style: AppTypography.bodyMedium.copyWith(
            color: getFgColor(),
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );

    return SizedBox(
      width: isFullWidth ? double.infinity : null,
      height: 48,
      child: Material(
        color: getBgColor(),
        borderRadius: AppRadius.bLg,
        child: InkWell(
          onTap: (isLoading || onPressed == null) ? null : onPressed,
          borderRadius: AppRadius.bLg,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.s6,
              vertical: AppSpacing.s2,
            ),
            child: Center(child: buttonChild),
          ),
        ),
      ),
    );
  }
}
