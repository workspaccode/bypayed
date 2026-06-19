import 'package:bypayed/core/constants/category_colors.dart';
import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/core/theme/app_text_styles.dart';
import 'package:bypayed/features/expenses/domain/entities/transaction_entity.dart';
import 'package:bypayed/features/expenses/presentation/widgets/category_item.dart';
import 'package:bypayed/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class _CategoryData {
  final TransactionCategory category;
  final IconData icon;
  final Color color;

  const _CategoryData({required this.category, required this.icon, required this.color});
}

/// Grid of category items for transaction selection.
class CategoryGrid extends StatelessWidget {
  final TransactionCategory? selectedCategory;
  final ValueChanged<TransactionCategory>? onCategorySelected;

  const CategoryGrid({
    super.key,
    this.selectedCategory,
    this.onCategorySelected,
  });

  static const List<_CategoryData> _categories = [
    _CategoryData(category: TransactionCategory.food, icon: Icons.restaurant_rounded, color: CategoryColors.food),
    _CategoryData(category: TransactionCategory.transport, icon: Icons.directions_car_rounded, color: CategoryColors.transport),
    _CategoryData(category: TransactionCategory.bills, icon: Icons.receipt_long_rounded, color: CategoryColors.bills),
    _CategoryData(category: TransactionCategory.entertainment, icon: Icons.movie_rounded, color: CategoryColors.entertainment),
    _CategoryData(category: TransactionCategory.shopping, icon: Icons.shopping_bag_rounded, color: CategoryColors.shopping),
    _CategoryData(category: TransactionCategory.salary, icon: Icons.attach_money_rounded, color: CategoryColors.salary),
    _CategoryData(category: TransactionCategory.other, icon: Icons.more_horiz_rounded, color: CategoryColors.other),
  ];

  String _localizedCategoryName(AppLocalizations l10n, TransactionCategory category) {
    switch (category) {
      case TransactionCategory.food: return l10n.food;
      case TransactionCategory.transport: return l10n.transport;
      case TransactionCategory.bills: return l10n.bills;
      case TransactionCategory.entertainment: return l10n.entertainment;
      case TransactionCategory.shopping: return l10n.shopping;
      case TransactionCategory.salary: return l10n.salary;
      case TransactionCategory.other: return l10n.other;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.category,
          style: AppTextStyles.caption.copyWith(
            color: AppColors.mutedForeground,
          ),
        ),
        const SizedBox(height: AppSpacing.space4),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 1.2,
          ),
          itemCount: _categories.length,
          itemBuilder: (context, index) {
            final cat = _categories[index];
            return CategoryItem(
              icon: cat.icon,
              label: _localizedCategoryName(l10n, cat.category),
              color: cat.color,
              isSelected: selectedCategory == cat.category,
              onTap: () => onCategorySelected?.call(cat.category),
            );
          },
        ),
      ],
    );
  }
}
