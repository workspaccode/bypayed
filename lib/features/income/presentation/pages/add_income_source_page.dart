import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_radius.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/core/theme/app_text_styles.dart';
import 'package:bypayed/features/income/domain/entities/income_source_entity.dart';
import 'package:bypayed/features/income/presentation/cubit/income_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AddIncomeSourcePage extends StatefulWidget {
  const AddIncomeSourcePage({super.key});

  @override
  State<AddIncomeSourcePage> createState() => _AddIncomeSourcePageState();
}

class _AddIncomeSourcePageState extends State<AddIncomeSourcePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _amountController = TextEditingController();
  final _tagController = TextEditingController();
  final _dayController = TextEditingController();

  IncomeType _selectedType = IncomeType.salary;
  bool _isRecurring = true;

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    _tagController.dispose();
    _dayController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('إضافة مصدر دخل'),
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

            // Income Type Selector
            Text(
              'نوع الدخل',
              style: AppTextStyles.bodyLarge.copyWith(
                color: AppColors.foreground,
              ),
            ),
            const SizedBox(height: AppSpacing.space3),
            _buildTypeSelector(),
            const SizedBox(height: AppSpacing.space6),

            // Name
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'اسم المصدر',
                hintText: 'مثال: راتب شركة XYZ',
                prefixIcon: Icon(Icons.label_outline_rounded),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'يرجى إدخال اسم المصدر';
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.space4),

            // Amount
            TextFormField(
              controller: _amountController,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[\d.]')),
              ],
              decoration: const InputDecoration(
                labelText: 'المبلغ',
                hintText: '0.00',
                prefixIcon: Icon(Icons.attach_money_rounded),
                suffixText: 'ج.م',
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'يرجى إدخال المبلغ';
                }
                final amount = double.tryParse(value);
                if (amount == null || amount <= 0) {
                  return 'يرجى إدخال مبلغ صحيح';
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.space4),

            // Tag (optional)
            TextFormField(
              controller: _tagController,
              decoration: const InputDecoration(
                labelText: 'وسم (اختياري)',
                hintText: 'مثال: Upwork، شركة فلان',
                prefixIcon: Icon(Icons.tag_rounded),
              ),
            ),
            const SizedBox(height: AppSpacing.space6),

            // Recurring toggle
            Container(
              padding: const EdgeInsets.all(AppSpacing.space4),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.repeat_rounded,
                    color: AppColors.primary,
                    size: 22,
                  ),
                  const SizedBox(width: AppSpacing.space3),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'دخل متكرر',
                          style: AppTextStyles.bodyLarge.copyWith(
                            color: AppColors.foreground,
                          ),
                        ),
                        Text(
                          'يتكرر كل شهر',
                          style: AppTextStyles.caption.copyWith(
                            color: AppColors.mutedForeground,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: _isRecurring,
                    onChanged: (value) {
                      setState(() => _isRecurring = value);
                    },
                    activeThumbColor: AppColors.primary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.space4),

            // Day of Month (only if recurring)
            if (_isRecurring) ...[
              TextFormField(
                controller: _dayController,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  _DayInputFormatter(),
                ],
                decoration: const InputDecoration(
                  labelText: 'يوم الاستلام في الشهر',
                  hintText: '25',
                  prefixIcon: Icon(Icons.calendar_today_rounded),
                ),
                validator: (value) {
                  if (_isRecurring &&
                      (value == null || value.trim().isEmpty)) {
                    return 'يرجى إدخال يوم الاستلام';
                  }
                  if (value != null && value.isNotEmpty) {
                    final day = int.tryParse(value);
                    if (day == null || day < 1 || day > 31) {
                      return 'يرجى إدخال يوم صحيح (1-31)';
                    }
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSpacing.space6),
            ],

            // Submit Button
            const SizedBox(height: AppSpacing.space4),
            SizedBox(
              height: 56,
              child: ElevatedButton(
                onPressed: _submit,
                child: const Text('حفظ مصدر الدخل'),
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
      children: IncomeType.values.map((type) {
        final isSelected = type == _selectedType;
        return GestureDetector(
          onTap: () => setState(() => _selectedType = type),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.space4,
              vertical: AppSpacing.space3,
            ),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary10 : AppColors.card,
              borderRadius: BorderRadius.circular(AppRadius.xl),
              border: Border.all(
                color:
                    isSelected ? AppColors.primary : AppColors.border,
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(type.icon, style: const TextStyle(fontSize: 18)),
                const SizedBox(width: AppSpacing.space2),
                Text(
                  type.arabicName,
                  style: AppTextStyles.body.copyWith(
                    color: isSelected
                        ? AppColors.primary
                        : AppColors.foreground,
                    fontWeight:
                        isSelected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final source = IncomeSourceEntity(
      id: 0, // Auto-generated
      name: _nameController.text.trim(),
      amount: double.parse(_amountController.text.trim()),
      type: _selectedType,
      tag: _tagController.text.trim().isEmpty
          ? null
          : _tagController.text.trim(),
      dayOfMonth: _dayController.text.trim().isEmpty
          ? null
          : int.parse(_dayController.text.trim()),
      isRecurring: _isRecurring,
      createdAt: DateTime.now(),
    );

    context.read<IncomeCubit>().addIncomeSource(source);
    context.pop();
  }
}

class _DayInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) return newValue;
    final value = int.tryParse(newValue.text);
    if (value == null || value > 31) return oldValue;
    return newValue;
  }
}
