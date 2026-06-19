import 'package:bypayed/core/constants/app_routes.dart';
import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_radius.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/core/theme/app_text_styles.dart';
import 'package:bypayed/features/budget/domain/entities/budget_entity.dart';
import 'package:bypayed/features/budget/presentation/cubit/budget_cubit.dart';
import 'package:bypayed/features/budget/presentation/cubit/budget_state.dart';
import 'package:bypayed/features/expenses/domain/entities/transaction_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class BudgetPage extends StatefulWidget {
  const BudgetPage({super.key});

  @override
  State<BudgetPage> createState() => _BudgetPageState();
}

class _BudgetPageState extends State<BudgetPage> {
  @override
  void initState() {
    super.initState();
    context.read<BudgetCubit>().loadBudget();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocBuilder<BudgetCubit, BudgetState>(
        builder: (context, state) {
          if (state is BudgetLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is BudgetError) {
            return Center(
              child: Text(
                state.message,
                style: AppTextStyles.body.copyWith(color: Colors.red),
              ),
            );
          }

          if (state is BudgetEmpty) {
            return _buildEmptyState(state.year, state.month);
          }

          if (state is BudgetLoaded) {
            final budget = state.budget;
            return RefreshIndicator(
              onRefresh: () => context.read<BudgetCubit>().loadBudget(),
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenHorizontal,
                  vertical: AppSpacing.space4,
                ),
                children: [
                  // Budget Overview Card
                  _buildOverviewCard(budget),
                  const SizedBox(height: AppSpacing.space5),

                  // Smart Suggestions
                  if (state.suggestions.isNotEmpty) ...[
                    _buildSuggestionsSection(state.suggestions),
                    const SizedBox(height: AppSpacing.space5),
                  ],

                  // Category Budgets
                  _buildCategoryBudgetsSection(budget),
                  const SizedBox(height: AppSpacing.space8),
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildOverviewCard(BudgetEntity budget) {
    final progress = budget.percentage;
    final color = _getAlertColor(budget.alertLevel);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.space5),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'الميزانية الإجمالية لشهر ${budget.month}/${budget.year}',
                style: AppTextStyles.body.copyWith(color: AppColors.mutedForeground),
              ),
              IconButton(
                onPressed: () => context.push(AppRoutes.setBudget, extra: budget),
                icon: Icon(Icons.edit_rounded, color: AppColors.primary),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.space4),

          // Gauge progress indicator
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 140,
                height: 140,
                child: CircularProgressIndicator(
                  value: progress.clamp(0.0, 1.0),
                  strokeWidth: 14,
                  backgroundColor: AppColors.muted,
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${(progress * 100).toStringAsFixed(0)}٪',
                    style: AppTextStyles.display.copyWith(
                      fontSize: 32,
                      color: AppColors.foreground,
                    ),
                  ),
                  Text(
                    budget.alertLevel.arabicLabel,
                    style: AppTextStyles.caption.copyWith(
                      color: color,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.space5),

          // Stats
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildOverviewStat(
                'الحد الأقصى',
                '${budget.effectiveLimit.toStringAsFixed(0)} ج.م',
                AppColors.foreground,
              ),
              _buildOverviewStat(
                'تم إنفاقه',
                '${budget.totalSpent.toStringAsFixed(0)} ج.م',
                color,
              ),
              _buildOverviewStat(
                'المتبقي',
                '${budget.remainingAmount.toStringAsFixed(0)} ج.م',
                Colors.green,
              ),
            ],
          ),

          if (budget.rolloverEnabled && budget.rolloverAmount > 0) ...[
            const SizedBox(height: AppSpacing.space4),
            const Divider(),
            const SizedBox(height: AppSpacing.space3),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.arrow_right_alt_rounded, size: 16, color: Colors.green),
                const SizedBox(width: 6),
                Text(
                  'مضاف ${budget.rolloverAmount.toStringAsFixed(0)} ج.م مرحلة من الشهر السابق',
                  style: AppTextStyles.caption.copyWith(color: AppColors.mutedForeground),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildOverviewStat(String label, String value, Color valueColor) {
    return Column(
      children: [
        Text(
          label,
          style: AppTextStyles.caption.copyWith(color: AppColors.mutedForeground),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: AppTextStyles.headline.copyWith(
            color: valueColor,
            fontSize: 16,
          ),
        ),
      ],
    );
  }

  Widget _buildSuggestionsSection(List<SmartSuggestion> suggestions) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'نصائح واقتراحات ذكية',
          style: AppTextStyles.headline.copyWith(color: AppColors.foreground),
        ),
        const SizedBox(height: AppSpacing.space3),
        ...suggestions.map((suggestion) {
          final isWarning = suggestion.type == 'warning';
          final isSuccess = suggestion.type == 'success';
          final bgColor = isWarning
              ? Colors.red.withValues(alpha: 0.08)
              : isSuccess
                  ? Colors.green.withValues(alpha: 0.08)
                  : AppColors.primary10;
          final border = Border.all(
            color: isWarning
                ? Colors.red.withValues(alpha: 0.2)
                : isSuccess
                    ? Colors.green.withValues(alpha: 0.2)
                    : AppColors.primary.withValues(alpha: 0.2),
          );
          return Container(
            margin: const EdgeInsets.only(bottom: AppSpacing.space2),
            padding: const EdgeInsets.all(AppSpacing.space4),
            decoration: BoxDecoration(
              color: bgColor,
              border: border,
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    suggestion.message,
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.foreground,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildCategoryBudgetsSection(BudgetEntity budget) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'ميزانية الفئات والمصروفات',
              style: AppTextStyles.headline.copyWith(color: AppColors.foreground),
            ),
            TextButton(
              onPressed: () => context.push(AppRoutes.setBudget, extra: budget),
              child: const Text('إدارة الفئات'),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.space3),
        if (budget.categoryBudgets.isEmpty)
          Container(
            padding: const EdgeInsets.all(AppSpacing.space6),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(color: AppColors.border),
            ),
            child: Center(
              child: Text(
                'لم يتم تحديد حدود ميزانية للفئات بعد',
                style: AppTextStyles.body.copyWith(color: AppColors.mutedForeground),
              ),
            ),
          )
        else
          ...budget.categoryBudgets.map((cat) {
            final spentProgress = cat.percentage;
            final catColor = _getAlertColor(cat.alertLevel);
            return Container(
              margin: const EdgeInsets.only(bottom: AppSpacing.space3),
              padding: const EdgeInsets.all(AppSpacing.space4),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${_getCategoryEmoji(cat.category)} ${_getCategoryArabicName(cat.category)}',
                        style: AppTextStyles.headline.copyWith(fontSize: 15),
                      ),
                      Text(
                        '${cat.spentAmount.toStringAsFixed(0)} / ${cat.limitAmount.toStringAsFixed(0)} ج.م',
                        style: AppTextStyles.caption.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.foreground,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.space3),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                    child: LinearProgressIndicator(
                      value: spentProgress.clamp(0.0, 1.0),
                      backgroundColor: AppColors.muted,
                      valueColor: AlwaysStoppedAnimation<Color>(catColor),
                      minHeight: 8,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.space2),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'مستهلك: ${(spentProgress * 100).toStringAsFixed(0)}٪',
                        style: AppTextStyles.caption.copyWith(color: AppColors.mutedForeground),
                      ),
                      Text(
                        cat.alertLevel.arabicLabel,
                        style: AppTextStyles.caption.copyWith(
                          color: catColor,
                          fontWeight: FontWeight.w700,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),
      ],
    );
  }

  Widget _buildEmptyState(int year, int month) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('🚦', style: TextStyle(fontSize: 64)),
          const SizedBox(height: AppSpacing.space4),
          Text(
            'لا توجد ميزانية محددة لهذا الشهر',
            style: AppTextStyles.headline.copyWith(color: AppColors.foreground),
          ),
          const SizedBox(height: AppSpacing.space2),
          Text(
            'حدد ميزانية ومستوى إنفاق آمن لشهر $month/$year لتجنب الديون وتتبع مصروفاتك بذكاء',
            textAlign: TextAlign.center,
            style: AppTextStyles.body.copyWith(color: AppColors.mutedForeground),
          ),
          const SizedBox(height: AppSpacing.space6),
          ElevatedButton(
            onPressed: () => context.push(AppRoutes.setBudget),
            child: const Text('إعداد ميزانية الشهر الجديد'),
          ),
        ],
      ),
    );
  }

  Color _getAlertColor(BudgetAlertLevel level) {
    switch (level) {
      case BudgetAlertLevel.green:
        return Colors.green;
      case BudgetAlertLevel.yellow:
        return Colors.amber[600]!;
      case BudgetAlertLevel.orange:
        return Colors.orange;
      case BudgetAlertLevel.red:
        return Colors.red;
    }
  }

  String _getCategoryArabicName(TransactionCategory category) {
    switch (category) {
      case TransactionCategory.food:
        return 'طعام';
      case TransactionCategory.transport:
        return 'مواصلات';
      case TransactionCategory.bills:
        return 'فواتير';
      case TransactionCategory.entertainment:
        return 'ترفيه';
      case TransactionCategory.shopping:
        return 'تسوق';
      case TransactionCategory.salary:
        return 'راتب';
      case TransactionCategory.other:
        return 'أخرى';
    }
  }

  String _getCategoryEmoji(TransactionCategory category) {
    switch (category) {
      case TransactionCategory.food:
        return '🍔';
      case TransactionCategory.transport:
        return '🚗';
      case TransactionCategory.bills:
        return '🧾';
      case TransactionCategory.entertainment:
        return '🎬';
      case TransactionCategory.shopping:
        return '🛍️';
      case TransactionCategory.salary:
        return '💼';
      case TransactionCategory.other:
        return '📦';
    }
  }
}
