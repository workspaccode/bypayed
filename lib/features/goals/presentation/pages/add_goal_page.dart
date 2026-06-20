import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_radius.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/core/theme/app_text_styles.dart';
import 'package:bypayed/features/goals/domain/entities/goal_entity.dart';
import 'package:bypayed/features/goals/presentation/cubit/goals_cubit.dart';
import 'package:bypayed/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AddGoalPage extends StatefulWidget {
  const AddGoalPage({super.key});

  @override
  State<AddGoalPage> createState() => _AddGoalPageState();
}

class _AddGoalPageState extends State<AddGoalPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _targetController = TextEditingController();
  final _allocationController = TextEditingController();

  GoalType _selectedType = GoalType.custom;
  String _selectedIcon = '⭐';
  String _selectedColorHex = '4F46E5'; // indigo
  bool _isAutoDeduct = true;
  DateTime? _selectedDeadline;

  final List<String> _colors = [
    '4F46E5', // Indigo
    '0EA5E9', // Sky Blue
    '10B981', // Emerald Green
    'F59E0B', // Amber
    'EF4444', // Red
    'EC4899', // Pink
    '8B5CF6', // Purple
  ];

  final List<String> _emojis = [
    '⭐', '🏠', '✈️', '💻', '🚨', '👨‍👩‍👧‍👦', '🚗', '🎓', '💍', '💼', '💰', '📉', '🎁'
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _targetController.dispose();
    _allocationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(l10n.addGoal),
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

            // Goal Type Selector
            Text(
              l10n.goalType,
              style: AppTextStyles.bodyLarge.copyWith(color: AppColors.foreground),
            ),
            const SizedBox(height: AppSpacing.space2),
            _buildTypeSelector(),
            const SizedBox(height: AppSpacing.space5),

            // Name
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: l10n.goalName,
                hintText: l10n.goalNameHint,
                prefixIcon: const Icon(Icons.star_outline_rounded),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return l10n.pleaseEnterGoalName;
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.space4),

            // Target Amount
            TextFormField(
              controller: _targetController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[\d.]'))],
              decoration: InputDecoration(
                labelText: l10n.targetAmount,
                hintText: '0.00',
                prefixIcon: const Icon(Icons.flag_outlined),
                suffixText: l10n.egp,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return l10n.pleaseEnterTargetAmount;
                }
                final amount = double.tryParse(value);
                if (amount == null || amount <= 0) {
                  return l10n.pleaseEnterValidAmount;
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.space4),

            // Monthly Allocation
            TextFormField(
              controller: _allocationController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[\d.]'))],
              decoration: InputDecoration(
                labelText: l10n.monthlyAllocation,
                hintText: '0.00',
                prefixIcon: const Icon(Icons.savings_outlined),
                suffixText: l10n.egpMonthly,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return l10n.pleaseEnterMonthlyAllocation;
                }
                final amount = double.tryParse(value);
                if (amount == null || amount < 0) {
                  return l10n.pleaseEnterValidAmount;
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.space5),

            // Emoji & Color Selection
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.goalIcon, style: AppTextStyles.caption.copyWith(color: AppColors.mutedForeground)),
                      const SizedBox(height: 6),
                      _buildEmojiDropdown(),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.space4),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.goalColor, style: AppTextStyles.caption.copyWith(color: AppColors.mutedForeground)),
                      const SizedBox(height: 6),
                      _buildColorDropdown(),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.space5),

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
                  Icon(Icons.autorenew_rounded, color: AppColors.primary, size: 22),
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
                          l10n.autoDeductHint,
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

            // Deadline selector
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.space4),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.lg),
                side: BorderSide(color: AppColors.border),
              ),
              tileColor: AppColors.card,
              leading: Icon(Icons.date_range_rounded, color: AppColors.primary),
              title: Text(
                _selectedDeadline == null
                    ? l10n.deadlineOptional
                    : l10n.deadlineSelected(_formatDate(_selectedDeadline!)),
                style: AppTextStyles.body.copyWith(
                  color: _selectedDeadline == null ? AppColors.mutedForeground : AppColors.foreground,
                ),
              ),
              trailing: _selectedDeadline != null
                  ? IconButton(
                      icon: const Icon(Icons.clear, size: 18),
                      onPressed: () => setState(() => _selectedDeadline = null),
                    )
                  : null,
              onTap: _pickDeadline,
            ),

            const SizedBox(height: AppSpacing.space6),

            // Save Button
            SizedBox(
              height: 56,
              child: ElevatedButton(
                onPressed: _submit,
                child: Text(l10n.saveGoal),
              ),
            ),
            const SizedBox(height: AppSpacing.space8),
          ],
        ),
      ),
    );
  }

  Widget _buildTypeSelector() {
    return Wrap(
      spacing: AppSpacing.space2,
      runSpacing: AppSpacing.space2,
      children: GoalType.values.map((type) {
        final isSelected = type == _selectedType;
        return GestureDetector(
          onTap: () {
            setState(() {
              _selectedType = type;
              _selectedIcon = type.defaultIcon;
            });
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary10 : AppColors.card,
              borderRadius: BorderRadius.circular(AppRadius.xl),
              border: Border.all(
                color: isSelected ? AppColors.primary : AppColors.border,
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(type.defaultIcon, style: const TextStyle(fontSize: 16)),
                const SizedBox(width: 6),
                Text(
                  _getGoalTypeName(context, type),
                  style: AppTextStyles.body.copyWith(
                    color: isSelected ? AppColors.primary : AppColors.foreground,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  String _getGoalTypeName(BuildContext context, GoalType type) {
    final l10n = AppLocalizations.of(context)!;
    switch (type) {
      case GoalType.rent:
        return l10n.goalTypeRent;
      case GoalType.travel:
        return l10n.goalTypeTravel;
      case GoalType.tech:
        return l10n.goalTypeTech;
      case GoalType.emergency:
        return l10n.goalTypeEmergency;
      case GoalType.family:
        return l10n.goalTypeFamily;
      case GoalType.custom:
        return l10n.goalTypeCustom;
    }
  }

  Widget _buildEmojiDropdown() {
    return DropdownButtonFormField<String>(
      initialValue: _selectedIcon,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
      ),
      items: _emojis.map((emoji) {
        return DropdownMenuItem<String>(
          value: emoji,
          child: Text(emoji, style: const TextStyle(fontSize: 20)),
        );
      }).toList(),
      onChanged: (val) {
        if (val != null) setState(() => _selectedIcon = val);
      },
    );
  }

  Widget _buildColorDropdown() {
    final l10n = AppLocalizations.of(context)!;
    return DropdownButtonFormField<String>(
      initialValue: _selectedColorHex,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
      ),
      items: _colors.map((colorHex) {
        final color = Color(int.parse('0xFF$colorHex'));
        return DropdownMenuItem<String>(
          value: colorHex,
          child: Row(
            children: [
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              Text(l10n.thisColor),
            ],
          ),
        );
      }).toList(),
      onChanged: (val) {
        if (val != null) setState(() => _selectedColorHex = val);
      },
    );
  }

  Future<void> _pickDeadline() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 30)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 3650)),
    );
    if (picked != null) {
      setState(() => _selectedDeadline = picked);
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final goal = GoalEntity(
      id: 0,
      name: _nameController.text.trim(),
      icon: _selectedIcon,
      colorHex: _selectedColorHex,
      targetAmount: double.parse(_targetController.text),
      currentAmount: 0.0,
      priority: 5, // Default lowest priority, will be auto-ordered
      monthlyAllocation: double.parse(_allocationController.text),
      deadline: _selectedDeadline,
      type: _selectedType,
      isAutoDeduct: _isAutoDeduct,
      status: GoalStatus.active,
      createdAt: DateTime.now(),
    );

    context.read<GoalsCubit>().addGoal(goal);
    context.pop();
  }

  String _formatDate(DateTime date) {
    return '${date.year}/${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}';
  }
}
