import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_radius.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/core/theme/app_text_styles.dart';
import 'package:bypayed/features/budget/domain/entities/budget_entity.dart';
import 'package:bypayed/features/budget/presentation/cubit/budget_cubit.dart';
import 'package:bypayed/features/expenses/domain/entities/transaction_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SetBudgetPage extends StatefulWidget {
  final BudgetEntity? existingBudget;

  const SetBudgetPage({super.key, this.existingBudget});

  @override
  State<SetBudgetPage> createState() => _SetBudgetPageState();
}

class _SetBudgetPageState extends State<SetBudgetPage> {
  final _formKey = GlobalKey<FormState>();
  final _limitController = TextEditingController();
  final _rolloverController = TextEditingController();
  
  bool _rolloverEnabled = false;
  
  // Keep track of limits for each category
  final Map<TransactionCategory, bool> _categoryEnabled = {};
  final Map<TransactionCategory, TextEditingController> _categoryControllers = {};

  @override
  void initState() {
    super.initState();
    
    // Initialize category tracking
    for (final cat in TransactionCategory.values) {
      if (cat == TransactionCategory.salary) continue; // income
      _categoryEnabled[cat] = false;
      _categoryControllers[cat] = TextEditingController();
    }

    // Load existing values if editing
    if (widget.existingBudget != null) {
      final b = widget.existingBudget!;
      _limitController.text = b.monthlyLimit.toStringAsFixed(0);
      _rolloverEnabled = b.rolloverEnabled;
      _rolloverController.text = b.rolloverAmount.toStringAsFixed(0);

      for (final catBudget in b.categoryBudgets) {
        final cat = catBudget.category;
        if (_categoryEnabled.containsKey(cat)) {
          _categoryEnabled[cat] = true;
          _categoryControllers[cat]!.text = catBudget.limitAmount.toStringAsFixed(0);
        }
      }
    }
  }

  @override
  void dispose() {
    _limitController.dispose();
    _rolloverController.dispose();
    for (final ctrl in _categoryControllers.values) {
      ctrl.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(widget.existingBudget != null ? 'تعديل الميزانية' : 'إعداد ميزانية جديدة'),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.close_rounded),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
          children: [
            const SizedBox(height: AppSpacing.space4),

            // Overall Monthly Limit
            TextFormField(
              controller: _limitController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[\d.]'))],
              decoration: const InputDecoration(
                labelText: 'الميزانية الكلية للشهر',
                hintText: '0.00',
                prefixIcon: Icon(Icons.speed_rounded),
                suffixText: 'ج.م',
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'يرجى تحديد الميزانية الكلية';
                }
                final val = double.tryParse(value);
                if (val == null || val <= 0) {
                  return 'مبلغ غير صحيح';
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.space5),

            // Rollover toggle
            Container(
              padding: const EdgeInsets.all(AppSpacing.space4),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.arrow_right_alt_rounded, color: AppColors.primary, size: 22),
                      const SizedBox(width: AppSpacing.space3),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'ترحيل الميزانية المتبقية',
                              style: AppTextStyles.bodyLarge.copyWith(color: AppColors.foreground),
                            ),
                            Text(
                              'إضافة ما تبقى من ميزانية الشهر الماضي',
                              style: AppTextStyles.caption.copyWith(color: AppColors.mutedForeground),
                            ),
                          ],
                        ),
                      ),
                      Switch(
                        value: _rolloverEnabled,
                        onChanged: (value) {
                          setState(() => _rolloverEnabled = value);
                        },
                        activeThumbColor: AppColors.primary,
                      ),
                    ],
                  ),
                  if (_rolloverEnabled) ...[
                    const SizedBox(height: AppSpacing.space4),
                    TextFormField(
                      controller: _rolloverController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[\d.]'))],
                      decoration: const InputDecoration(
                        labelText: 'المبلغ المرحل من ميزانية الشهر السابق',
                        hintText: '0.00',
                        prefixIcon: Icon(Icons.add_card_rounded),
                        suffixText: 'ج.م',
                      ),
                      validator: (value) {
                        if (_rolloverEnabled && (value == null || value.trim().isEmpty)) {
                          return 'يرجى تحديد المبلغ المرحل';
                        }
                        return null;
                      },
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.space6),

            // Category Limits Title
            Text(
              'حدود الميزانية حسب الفئات',
              style: AppTextStyles.headline.copyWith(color: AppColors.foreground),
            ),
            const SizedBox(height: AppSpacing.space3),

            // Categories loop
            ...TransactionCategory.values
                .where((cat) => cat != TransactionCategory.salary)
                .map((cat) => _buildCategoryLimitField(cat)),

            const SizedBox(height: AppSpacing.space6),

            // Submit button
            SizedBox(
              height: 56,
              child: ElevatedButton(
                onPressed: _submit,
                child: const Text('حفظ الميزانية والحدود'),
              ),
            ),
            const SizedBox(height: AppSpacing.space8),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryLimitField(TransactionCategory category) {
    final isEnabled = _categoryEnabled[category] ?? false;
    final controller = _categoryControllers[category]!;

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.space3),
      padding: const EdgeInsets.all(AppSpacing.space4),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(_getCategoryEmoji(category), style: const TextStyle(fontSize: 18)),
                  const SizedBox(width: 8),
                  Text(
                    _getCategoryArabicName(category),
                    style: AppTextStyles.body.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.foreground,
                    ),
                  ),
                ],
              ),
              Switch(
                value: isEnabled,
                onChanged: (val) {
                  setState(() => _categoryEnabled[category] = val);
                },
                activeThumbColor: AppColors.primary,
              ),
            ],
          ),
          if (isEnabled) ...[
            const SizedBox(height: AppSpacing.space3),
            TextFormField(
              controller: controller,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[\d.]'))],
              decoration: const InputDecoration(
                labelText: 'حد إنفاق الفئة',
                hintText: '0.00',
                suffixText: 'ج.م',
              ),
              validator: (value) {
                if (isEnabled && (value == null || value.trim().isEmpty)) {
                  return 'يرجى إدخال ميزانية الفئة';
                }
                final amount = double.tryParse(value ?? '');
                if (isEnabled && (amount == null || amount <= 0)) {
                  return 'مبلغ غير صحيح';
                }
                return null;
              },
            ),
          ],
        ],
      ),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final now = DateTime.now();
    final year = widget.existingBudget?.year ?? now.year;
    final month = widget.existingBudget?.month ?? now.month;
    
    final overallLimit = double.parse(_limitController.text);
    final rolloverAmt = _rolloverEnabled && _rolloverController.text.isNotEmpty
        ? double.parse(_rolloverController.text)
        : 0.0;

    final List<CategoryBudgetEntity> catBudgets = [];
    _categoryEnabled.forEach((category, enabled) {
      if (enabled) {
        final amt = double.parse(_categoryControllers[category]!.text);
        catBudgets.add(CategoryBudgetEntity(
          id: 0,
          budgetId: widget.existingBudget?.id ?? 0,
          category: category,
          limitAmount: amt,
        ));
      }
    });

    context.read<BudgetCubit>().setBudget(
          monthlyLimit: overallLimit,
          year: year,
          month: month,
          rolloverEnabled: _rolloverEnabled,
          rolloverAmount: rolloverAmt,
          categoryBudgets: catBudgets,
        );

    context.pop();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم حفظ وتحديث الميزانية بنجاح')),
    );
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
