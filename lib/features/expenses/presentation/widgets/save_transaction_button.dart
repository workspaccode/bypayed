import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_radius.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/core/theme/app_text_styles.dart';
import 'package:bypayed/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

/// Large primary CTA button for saving transactions.
class SaveTransactionButton extends StatelessWidget {
  final String? label;
  final VoidCallback? onPressed;
  final bool isLoading;

  const SaveTransactionButton({
    super.key,
    this.label,
    this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final buttonLabel = label ?? AppLocalizations.of(context)!.saveTransaction;
    return SizedBox(
      width: double.infinity,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          borderRadius: BorderRadius.circular(AppRadius.xl),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.space4),
            decoration: BoxDecoration(
              gradient: AppColors.ctaGradientLinear,
              borderRadius: BorderRadius.circular(AppRadius.xl),
              boxShadow: const [
                BoxShadow(
                  color: AppColors.fabGlow,
                  blurRadius: 20,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: Center(
              child: isLoading
                  ? SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: AppColors.primaryForeground,
                      ),
                    )
                  : Text(
                      buttonLabel,
                      style: AppTextStyles.bodyLarge.copyWith(
                        color: AppColors.primaryForeground,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
