import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_radius.dart';
import 'package:bypayed/l10n/app_localizations.dart';
import 'package:bypayed/shared/widgets/transaction_row.dart';
import 'package:flutter/material.dart';

class TransactionCard extends StatelessWidget {
  final String name;
  final String category;
  final String? date;
  final String amount;
  final Color iconBackgroundColor;
  final Color iconColor;
  final IconData icon;
  final bool isExpense;
  final VoidCallback? onTap;

  const TransactionCard({
    super.key,
    required this.name,
    required this.category,
    this.date,
    required this.amount,
    required this.iconBackgroundColor,
    required this.iconColor,
    required this.icon,
    this.isExpense = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final title = name.trim().isNotEmpty
        ? name
        : (category.trim().isNotEmpty
              ? category
              : (isExpense ? l10n.expense : l10n.incomeLabel));

    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.border50, width: 1),
      ),
      child: TransactionRow(
        name: title,
        category: category,
        date: date,
        amount: amount,
        iconBackgroundColor: iconBackgroundColor,
        iconColor: iconColor,
        icon: icon,
        isExpense: isExpense,
        onTap: onTap,
      ),
    );
  }
}
