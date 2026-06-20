import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_radius.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/core/theme/app_text_styles.dart';
import 'package:bypayed/features/goals/presentation/cubit/goals_cubit.dart';
import 'package:bypayed/features/goals/presentation/cubit/goals_state.dart';
import 'package:bypayed/features/supplies/domain/entities/supply_entity.dart';
import 'package:bypayed/features/supplies/presentation/cubit/supplies_cubit.dart';
import 'package:bypayed/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AddSupplyPage extends StatefulWidget {
  const AddSupplyPage({super.key});

  @override
  State<AddSupplyPage> createState() => _AddSupplyPageState();
}

class _AddSupplyPageState extends State<AddSupplyPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _costController = TextEditingController();
  final _notesController = TextEditingController();

  SupplyCategory _selectedCategory = SupplyCategory.personal;
  SupplyRecurrence _selectedRecurrence = SupplyRecurrence.monthly;
  DateTime? _selectedNextDueDate;
  bool _isAutoDeduct = false;
  int? _selectedLinkedGoalId;

  @override
  void initState() {
    super.initState();
    // Pre-load goals to make sure we can link them
    context.read<GoalsCubit>().loadGoals();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _costController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(l10n.addSupply),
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

            // Category Selection (ChoiceChips)
            Text(
              l10n.category,
              style: AppTextStyles.bodyLarge.copyWith(
                color: AppColors.foreground,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppSpacing.space2),
            Row(
              children: SupplyCategory.values.map((category) {
                final isSelected = category == _selectedCategory;
                return Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: ChoiceChip(
                    label: Text(_getCategoryName(context, category)),
                    selected: isSelected,
                    selectedColor: AppColors.primary10,
                    checkmarkColor: AppColors.primary,
                    labelStyle: AppTextStyles.body.copyWith(
                      color: isSelected ? AppColors.primary : AppColors.mutedForeground,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                    onSelected: (selected) {
                      if (selected) {
                        setState(() => _selectedCategory = category);
                      }
                    },
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: AppSpacing.space4),

            // Name
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: l10n.supplyName,
                hintText: l10n.supplyNameHint,
                prefixIcon: const Icon(Icons.shopping_bag_outlined),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return l10n.pleaseEnterSupplyName;
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.space4),

            // Cost
            TextFormField(
              controller: _costController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[\d.]'))],
              decoration: InputDecoration(
                labelText: l10n.costLabel,
                hintText: '0.00',
                prefixIcon: const Icon(Icons.monetization_on_outlined),
                suffixText: l10n.egp,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return l10n.pleaseEnterCost;
                }
                final val = double.tryParse(value);
                if (val == null || val <= 0) {
                  return l10n.pleaseEnterValidAmount;
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.space4),

            // Recurrence (ChoiceChips)
            Text(
              l10n.recurrenceLabel,
              style: AppTextStyles.bodyLarge.copyWith(
                color: AppColors.foreground,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppSpacing.space2),
            Wrap(
              spacing: 8.0,
              runSpacing: 4.0,
              children: SupplyRecurrence.values.map((recurrence) {
                final isSelected = recurrence == _selectedRecurrence;
                return ChoiceChip(
                  label: Text(_getRecurrenceName(context, recurrence)),
                  selected: isSelected,
                  selectedColor: AppColors.primary10,
                  checkmarkColor: AppColors.primary,
                  labelStyle: AppTextStyles.body.copyWith(
                    color: isSelected ? AppColors.primary : AppColors.mutedForeground,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    fontSize: 12,
                  ),
                  onSelected: (selected) {
                    if (selected) {
                      setState(() => _selectedRecurrence = recurrence);
                    }
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: AppSpacing.space5),

            // Next Due Date Selector
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.space4),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.lg),
                side: const BorderSide(color: AppColors.border),
              ),
              tileColor: AppColors.card,
              leading: const Icon(Icons.date_range_rounded, color: AppColors.primary),
              title: Text(
                _selectedNextDueDate == null
                    ? l10n.nextDueDate
                    : l10n.renewalDateSelected(_formatDate(_selectedNextDueDate!)),
                style: AppTextStyles.body.copyWith(
                  color: _selectedNextDueDate == null ? AppColors.mutedForeground : AppColors.foreground,
                ),
              ),
              trailing: _selectedNextDueDate != null
                  ? IconButton(
                      icon: const Icon(Icons.clear, size: 18),
                      onPressed: () => setState(() => _selectedNextDueDate = null),
                    )
                  : null,
              onTap: _pickNextDueDate,
            ),
            const SizedBox(height: AppSpacing.space4),

            // Auto deduct switch
            Container(
              padding: const EdgeInsets.all(AppSpacing.space4),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  const Icon(Icons.autorenew_rounded, color: AppColors.primary, size: 22),
                  const SizedBox(width: AppSpacing.space3),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.autoDeduct,
                          style: AppTextStyles.bodyLarge.copyWith(color: AppColors.foreground),
                        ),
                        Text(
                          l10n.autoDeductSupplyHint,
                          style: AppTextStyles.caption.copyWith(color: AppColors.mutedForeground),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: _isAutoDeduct,
                    onChanged: (value) => setState(() => _isAutoDeduct = value),
                    activeThumbColor: AppColors.primary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.space4),

            // Linked Goal Dropdown
            BlocBuilder<GoalsCubit, GoalsState>(
              builder: (context, goalsState) {
                final goals = goalsState.goals;
                if (goals.isEmpty) return const SizedBox.shrink();

                return DropdownButtonFormField<int?>(
                  decoration: InputDecoration(
                    labelText: l10n.linkGoalOptional,
                    prefixIcon: const Icon(Icons.flag_outlined),
                  ),
                  initialValue: _selectedLinkedGoalId,
                  items: [
                    DropdownMenuItem<int?>(
                      value: null,
                      child: Text(l10n.noLink),
                    ),
                    ...goals.map((g) {
                      return DropdownMenuItem<int?>(
                        value: g.id,
                        child: Text('${g.icon} ${g.name}'),
                      );
                    }),
                  ],
                  onChanged: (val) {
                    setState(() => _selectedLinkedGoalId = val);
                  },
                );
              },
            ),
            const SizedBox(height: AppSpacing.space4),

            // Notes
            TextFormField(
              controller: _notesController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: l10n.notesOptional,
                hintText: l10n.notesHint,
                alignLabelWithHint: true,
                prefixIcon: const Padding(
                  padding: EdgeInsets.only(bottom: 40.0),
                  child: Icon(Icons.notes_rounded),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.space6),

            // Save Button
            SizedBox(
              height: 56,
              child: ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.primaryForeground,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                  ),
                ),
                child: Text(
                  l10n.saveSupply,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.space8),
          ],
        ),
      ),
    );
  }

  String _getCategoryName(BuildContext context, SupplyCategory category) {
    final l10n = AppLocalizations.of(context)!;
    switch (category) {
      case SupplyCategory.personal:
        return l10n.personal;
      case SupplyCategory.work:
        return l10n.work;
      case SupplyCategory.home:
        return l10n.homeCategory;
    }
  }

  String _getRecurrenceName(BuildContext context, SupplyRecurrence recurrence) {
    final l10n = AppLocalizations.of(context)!;
    switch (recurrence) {
      case SupplyRecurrence.monthly:
        return l10n.monthly;
      case SupplyRecurrence.quarterly:
        return l10n.quarterly;
      case SupplyRecurrence.yearly:
        return l10n.yearly;
      case SupplyRecurrence.oneTime:
        return l10n.oneTime;
    }
  }

  Future<void> _pickNextDueDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
    );
    if (picked != null) {
      setState(() => _selectedNextDueDate = picked);
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final supply = SupplyEntity(
      id: 0,
      name: _nameController.text.trim(),
      category: _selectedCategory,
      cost: double.parse(_costController.text),
      recurrence: _selectedRecurrence,
      nextDueDate: _selectedNextDueDate,
      isAutoDeduct: _isAutoDeduct,
      linkedGoalId: _selectedLinkedGoalId,
      notes: _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
    );

    context.read<SuppliesCubit>().addSupply(supply);
    context.pop();
  }

  String _formatDate(DateTime date) {
    return '${date.year}/${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}';
  }
}
