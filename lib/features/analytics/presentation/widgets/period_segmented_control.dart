import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_radius.dart';
import 'package:bypayed/core/theme/app_text_styles.dart';
import 'package:bypayed/features/analytics/domain/entities/analytics_period.dart';
import 'package:bypayed/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class PeriodSegmentedControl extends StatelessWidget {
  final AnalyticsPeriod selectedPeriod;
  final ValueChanged<AnalyticsPeriod> onChanged;

  const PeriodSegmentedControl({
    super.key,
    required this.selectedPeriod,
    required this.onChanged,
  });

  String _localizePeriod(AppLocalizations l10n, AnalyticsPeriod period) {
    switch (period) {
      case AnalyticsPeriod.week:
        return l10n.week;
      case AnalyticsPeriod.month:
        return l10n.month;
      case AnalyticsPeriod.threeMonths:
        return l10n.threeMonths;
      case AnalyticsPeriod.all:
        return l10n.all;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final periods = AnalyticsPeriod.values;

    return Container(
      height: 56,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.full),
        border: Border.all(color: AppColors.border45),
      ),
      child: Row(
        textDirection: TextDirection.rtl,
        children: periods.map((period) {
          final isSelected = selectedPeriod == period;

          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(period),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppRadius.full),
                ),
                child: Text(
                  _localizePeriod(l10n, period),
                  style: AppTextStyles.body.copyWith(
                    color: isSelected
                        ? AppColors.primaryForeground
                        : AppColors.mutedForeground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
