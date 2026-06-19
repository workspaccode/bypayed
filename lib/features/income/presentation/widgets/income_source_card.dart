import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_radius.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/core/theme/app_text_styles.dart';
import 'package:bypayed/features/income/domain/entities/income_source_entity.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class IncomeSourceCard extends StatelessWidget {
  final IncomeSourceEntity source;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  const IncomeSourceCard({
    super.key,
    required this.source,
    this.onTap,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.space3),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.space4),
            child: Row(
              children: [
                // Icon container
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: _getTypeColor(source.type).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: Center(
                    child: Text(
                      source.type.icon,
                      style: const TextStyle(fontSize: 22),
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.space3),

                // Name + type + tag
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        source.name,
                        style: AppTextStyles.bodyLarge.copyWith(
                          color: AppColors.foreground,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Text(
                            source.type.arabicName,
                            style: AppTextStyles.caption.copyWith(
                              color: AppColors.mutedForeground,
                            ),
                          ),
                          if (source.tag != null) ...[
                            const SizedBox(width: AppSpacing.space2),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primary10,
                                borderRadius:
                                    BorderRadius.circular(AppRadius.full),
                              ),
                              child: Text(
                                source.tag!,
                                style: AppTextStyles.micro.copyWith(
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),

                // Amount + day
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${NumberFormat('#,##0', 'ar').format(source.amount)} ج.م',
                      style: AppTextStyles.transactionAmount.copyWith(
                        color: AppColors.success,
                      ),
                    ),
                    if (source.dayOfMonth != null)
                      Text(
                        'يوم ${source.dayOfMonth}',
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.mutedForeground,
                        ),
                      ),
                  ],
                ),

                // Delete
                if (onDelete != null) ...[
                  const SizedBox(width: AppSpacing.space2),
                  IconButton(
                    onPressed: onDelete,
                    icon: Icon(
                      Icons.delete_outline_rounded,
                      color: AppColors.destructive.withValues(alpha: 0.6),
                      size: 20,
                    ),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(
                      minWidth: 32,
                      minHeight: 32,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getTypeColor(IncomeType type) {
    switch (type) {
      case IncomeType.salary:
        return AppColors.primary;
      case IncomeType.freelance:
        return const Color(0xFF8B5CF6);
      case IncomeType.investment:
        return const Color(0xFF10B981);
      case IncomeType.bonus:
        return const Color(0xFFF59E0B);
      case IncomeType.gift:
        return const Color(0xFFEC4899);
      case IncomeType.other:
        return AppColors.mutedForeground;
    }
  }
}
