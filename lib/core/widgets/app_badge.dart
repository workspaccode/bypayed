import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_radius.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

enum AppBadgeVariant { success, warning, error, info }

class AppBadge extends StatelessWidget {
  final String label;
  final AppBadgeVariant variant;

  const AppBadge({
    super.key,
    required this.label,
    this.variant = AppBadgeVariant.info,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Color getBgColor() {
      switch (variant) {
        case AppBadgeVariant.success:
          return (isDark ? AppColors.successDark : AppColors.success).withValues(alpha: 0.15);
        case AppBadgeVariant.warning:
          return (isDark ? AppColors.warningDark : AppColors.warning).withValues(alpha: 0.15);
        case AppBadgeVariant.error:
          return (isDark ? AppColors.errorDark : AppColors.error).withValues(alpha: 0.15);
        case AppBadgeVariant.info:
          return AppColors.primaryHighlight.withValues(alpha: 0.3);
      }
    }

    Color getFgColor() {
      switch (variant) {
        case AppBadgeVariant.success:
          return isDark ? AppColors.successDark : AppColors.success;
        case AppBadgeVariant.warning:
          return isDark ? AppColors.warningDark : AppColors.warning;
        case AppBadgeVariant.error:
          return isDark ? AppColors.errorDark : AppColors.error;
        case AppBadgeVariant.info:
          return AppColors.primary;
      }
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s2,
        vertical: AppSpacing.s1,
      ),
      decoration: BoxDecoration(
        color: getBgColor(),
        borderRadius: AppRadius.bSm,
      ),
      child: Text(
        label,
        style: AppTypography.label.copyWith(
          color: getFgColor(),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
