import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_radius.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/core/theme/app_text_styles.dart';
import 'package:bypayed/features/income/domain/entities/income_summary.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Shows net income summary: gross income - deductions = net income.
class NetIncomeSummary extends StatelessWidget {
  final IncomeSummary summary;
  final String currency;

  const NetIncomeSummary({
    super.key,
    required this.summary,
    this.currency = 'ج.م',
  });

  static String _format(double amount) {
    return NumberFormat('#,##0', 'ar').format(amount);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screenHorizontal,
      ),
      decoration: BoxDecoration(
        gradient: AppColors.heroGradientLinear,
        borderRadius: BorderRadius.circular(AppRadius.heroCard),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.space6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Text(
              'صافي الدخل الشهري',
              style: AppTextStyles.body.copyWith(
                color: AppColors.withAlpha(AppColors.primaryForeground, 0.7),
              ),
            ),
            const SizedBox(height: AppSpacing.space2),

            // Net income amount
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  _format(summary.netIncome),
                  style: AppTextStyles.hero.copyWith(
                    color: AppColors.primaryForeground,
                  ),
                ),
                const SizedBox(width: AppSpacing.space2),
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    currency,
                    style: AppTextStyles.bodyLarge.copyWith(
                      color: AppColors.withAlpha(
                        AppColors.primaryForeground,
                        0.8,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.space6),

            // Divider
            Divider(
              color: AppColors.withAlpha(AppColors.primaryForeground, 0.1),
              thickness: 1,
              height: 1,
            ),
            const SizedBox(height: AppSpacing.space4),

            // Breakdown row
            Row(
              children: [
                Expanded(
                  child: _BreakdownItem(
                    label: 'دخل ثابت',
                    amount: _format(summary.totalRecurringIncome),
                    icon: Icons.repeat_rounded,
                    color: AppColors.success,
                  ),
                ),
                Container(
                  width: 1,
                  height: 40,
                  color: AppColors.withAlpha(
                    AppColors.primaryForeground,
                    0.1,
                  ),
                ),
                Expanded(
                  child: _BreakdownItem(
                    label: 'دخل إضافي',
                    amount: _format(summary.totalOneTimeIncome),
                    icon: Icons.add_circle_outline_rounded,
                    color: const Color(0xFF8B5CF6),
                  ),
                ),
                if (summary.totalDeductions > 0) ...[
                  Container(
                    width: 1,
                    height: 40,
                    color: AppColors.withAlpha(
                      AppColors.primaryForeground,
                      0.1,
                    ),
                  ),
                  Expanded(
                    child: _BreakdownItem(
                      label: 'استقطاعات',
                      amount: '-${_format(summary.totalDeductions)}',
                      icon: Icons.remove_circle_outline_rounded,
                      color: AppColors.destructive,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _BreakdownItem extends StatelessWidget {
  final String label;
  final String amount;
  final IconData icon;
  final Color color;

  const _BreakdownItem({
    required this.label,
    required this.amount,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.caption.copyWith(
            color: AppColors.withAlpha(AppColors.primaryForeground, 0.6),
          ),
        ),
        const SizedBox(height: AppSpacing.space1),
        Row(
          children: [
            Text(
              amount,
              style: AppTextStyles.bodyLarge.copyWith(
                color: AppColors.primaryForeground,
              ),
            ),
            const SizedBox(width: AppSpacing.space2),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppColors.withAlpha(color, 0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 12, color: color),
            ),
          ],
        ),
      ],
    );
  }
}
