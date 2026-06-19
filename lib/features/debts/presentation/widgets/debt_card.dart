import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_radius.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/core/theme/app_text_styles.dart';
import 'package:bypayed/features/debts/domain/entities/debt_entity.dart';
import 'package:flutter/material.dart';

class DebtCard extends StatelessWidget {
  final DebtEntity debt;
  final VoidCallback onTap;

  const DebtCard({
    super.key,
    required this.debt,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final progress = debt.progress;
    final isCompleted = debt.status == DebtStatus.completed;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.space3),
        padding: const EdgeInsets.all(AppSpacing.space4),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: AppColors.foreground.withValues(alpha: 0.02),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title & Status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    debt.name,
                    style: AppTextStyles.headline.copyWith(
                      color: AppColors.foreground,
                      decoration: isCompleted ? TextDecoration.lineThrough : null,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: isCompleted
                        ? Colors.green.withValues(alpha: 0.1)
                        : debt.status == DebtStatus.paused
                            ? Colors.orange.withValues(alpha: 0.1)
                            : AppColors.primary10,
                    borderRadius: BorderRadius.circular(AppRadius.full),
                  ),
                  child: Text(
                    debt.status.arabicName,
                    style: AppTextStyles.caption.copyWith(
                      color: isCompleted
                          ? Colors.green
                          : debt.status == DebtStatus.paused
                              ? Colors.orange
                              : AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.space3),

            // Remaining Amount
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  debt.remainingAmount.toStringAsFixed(0),
                  style: AppTextStyles.display.copyWith(
                    fontSize: 24,
                    color: AppColors.foreground,
                  ),
                ),
                const SizedBox(width: AppSpacing.space1),
                Text(
                  'ج.م متبقية',
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.space4),

            // Progress Bar
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'مدفوع: ${(progress * 100).toStringAsFixed(0)}٪',
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.mutedForeground,
                      ),
                    ),
                    Text(
                      '${debt.paidInstallments}/${debt.totalInstallments} قسط',
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.mutedForeground,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.space2),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: AppColors.muted,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      isCompleted ? Colors.green : AppColors.primary,
                    ),
                    minHeight: 8,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.space4),

            // Installment Detail
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.payment_rounded,
                      size: 16,
                      color: AppColors.mutedForeground,
                    ),
                    const SizedBox(width: AppSpacing.space1),
                    Text(
                      'القسط: ${debt.monthlyPayment.toStringAsFixed(0)} ج.م',
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.mutedForeground,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today_rounded,
                      size: 16,
                      color: AppColors.mutedForeground,
                    ),
                    const SizedBox(width: AppSpacing.space1),
                    Text(
                      'يوم ${debt.dueDayOfMonth} في الشهر',
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.mutedForeground,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
