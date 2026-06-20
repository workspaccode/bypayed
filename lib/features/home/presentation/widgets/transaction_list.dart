import 'package:bypayed/core/constants/category_colors.dart';
import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_radius.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/core/theme/app_text_styles.dart';
import 'package:bypayed/core/utils/date_formatter.dart';
import 'package:bypayed/features/expenses/domain/entities/transaction_entity.dart';
import 'package:bypayed/features/home/presentation/widgets/section_header.dart';
import 'package:bypayed/l10n/app_localizations.dart';
import 'package:bypayed/features/expenses/presentation/widgets/transaction_row.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TransactionList extends StatelessWidget {
  final List<TransactionEntity> transactions;
  final VoidCallback? onViewAll;
  final VoidCallback? onAddTransaction;

  const TransactionList({
    super.key,
    required this.transactions,
    this.onViewAll,
    this.onAddTransaction,
  });

  static Map<String, dynamic> _getCategoryStyle(TransactionCategory category) {
    switch (category) {
      case TransactionCategory.food:
        return {'icon': Icons.restaurant_rounded, 'color': CategoryColors.food};
      case TransactionCategory.transport:
        return {
          'icon': Icons.directions_car_rounded,
          'color': CategoryColors.transport,
        };
      case TransactionCategory.bills:
        return {
          'icon': Icons.receipt_long_rounded,
          'color': CategoryColors.bills,
        };
      case TransactionCategory.entertainment:
        return {
          'icon': Icons.movie_rounded,
          'color': CategoryColors.entertainment,
        };
      case TransactionCategory.shopping:
        return {
          'icon': Icons.shopping_bag_rounded,
          'color': CategoryColors.shopping,
        };
      case TransactionCategory.salary:
        return {
          'icon': Icons.account_balance_wallet_rounded,
          'color': CategoryColors.salary,
        };
      case TransactionCategory.other:
        return {
          'icon': Icons.more_horiz_rounded,
          'color': CategoryColors.other,
        };
    }
  }

  static String _getCategoryName(TransactionCategory category, AppLocalizations l10n) {
    switch (category) {
      case TransactionCategory.food:
        return l10n.food;
      case TransactionCategory.transport:
        return l10n.transport;
      case TransactionCategory.bills:
        return l10n.bills;
      case TransactionCategory.entertainment:
        return l10n.entertainment;
      case TransactionCategory.shopping:
        return l10n.shopping;
      case TransactionCategory.salary:
        return l10n.salary;
      case TransactionCategory.other:
        return l10n.other;
    }
  }

  static String _formatAmount(double amount, String currency) {
    return '${NumberFormat('#,##0.##', 'ar').format(amount)} $currency';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screenHorizontal,
      ),
      child: Column(
        children: [
          SectionHeader(
            title: AppLocalizations.of(context)!.recentTransactions,
            actionLabel: AppLocalizations.of(context)!.viewAll,
            onTap: onViewAll,
          ),
          const SizedBox(height: AppSpacing.space4),
          // Transaction card container
          Container(
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(color: AppColors.border45, width: 1),
            ),
            child: Column(
              children: transactions.isEmpty
                  ? [
                      Padding(
                        padding: const EdgeInsets.all(AppSpacing.space6),
                        child: Column(
                          children: [
                            Text(
                              AppLocalizations.of(context)!.addFirstTransaction,
                              style: AppTextStyles.body.copyWith(
                                color: AppColors.mutedForeground,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.space4),
                            if (onAddTransaction != null)
                              ElevatedButton(
                                onPressed: onAddTransaction,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  foregroundColor: AppColors.primaryForeground,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      AppRadius.md,
                                    ),
                                  ),
                                ),
                                child: Text(
                                  AppLocalizations.of(context)!.addTransaction,
                                  style: AppTextStyles.body.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ]
                  : transactions.take(3).map((transaction) {
                      final l10n = AppLocalizations.of(context)!;
                      final style = _getCategoryStyle(transaction.category);
                      final categoryName = _getCategoryName(
                        transaction.category,
                        l10n,
                      );
                      final isExpense =
                          transaction.type == TransactionType.expense;
                      final title = transaction.note.trim().isNotEmpty
                          ? transaction.note
                          : (categoryName.trim().isNotEmpty
                                ? categoryName
                                : (isExpense ? l10n.expense : l10n.incomeLabel));
                      return Column(
                        children: [
                          TransactionRow(
                            name: title,
                            category: categoryName,
                            date: DateFormatter.formatTransactionDate(
                              transaction.date, context,
                            ),
                            amount: _formatAmount(transaction.amount, l10n.egp),
                            iconBackgroundColor: AppColors.withAlpha(
                              style['color'] as Color,
                              0.15,
                            ),
                            iconColor: style['color'] as Color,
                            icon: style['icon'] as IconData,
                            isExpense: isExpense,
                          ),
                          if (transaction != transactions.last &&
                              transaction != transactions.take(3).last)
                            const Divider(
                              color: AppColors.border45,
                              indent: AppSpacing.space5,
                              endIndent: AppSpacing.space5,
                            ),
                        ],
                      );
                    }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
