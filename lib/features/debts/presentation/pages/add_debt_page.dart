import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/features/debts/domain/entities/debt_entity.dart';
import 'package:bypayed/features/debts/presentation/cubit/debts_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AddDebtPage extends StatefulWidget {
  const AddDebtPage({super.key});

  @override
  State<AddDebtPage> createState() => _AddDebtPageState();
}

class _AddDebtPageState extends State<AddDebtPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _totalAmountController = TextEditingController();
  final _remainingAmountController = TextEditingController();
  final _monthlyPaymentController = TextEditingController();
  final _installmentsController = TextEditingController();
  final _interestController = TextEditingController();
  final _dayController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _totalAmountController.dispose();
    _remainingAmountController.dispose();
    _monthlyPaymentController.dispose();
    _installmentsController.dispose();
    _interestController.dispose();
    _dayController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('إضافة قسط أو دين'),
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

            // Debt Name
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'اسم القسط / الدين',
                hintText: 'مثال: قسط السيارة، تمويل عقاري',
                prefixIcon: Icon(Icons.label_outline_rounded),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'يرجى إدخال اسم القسط';
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.space4),

            // Total Amount
            TextFormField(
              controller: _totalAmountController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[\d.]')),
              ],
              decoration: const InputDecoration(
                labelText: 'المبلغ الإجمالي للدين',
                hintText: '0.00',
                prefixIcon: Icon(Icons.account_balance_wallet_rounded),
                suffixText: 'ج.م',
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'يرجى إدخال المبلغ الإجمالي';
                }
                final amount = double.tryParse(value);
                if (amount == null || amount <= 0) {
                  return 'يرجى إدخال مبلغ صحيح';
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.space4),

            // Remaining Amount
            TextFormField(
              controller: _remainingAmountController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[\d.]')),
              ],
              decoration: const InputDecoration(
                labelText: 'المبلغ المتبقي حالياً',
                hintText: '0.00',
                prefixIcon: Icon(Icons.hourglass_bottom_rounded),
                suffixText: 'ج.م',
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'يرجى إدخال المبلغ المتبقي';
                }
                final remaining = double.tryParse(value);
                if (remaining == null || remaining < 0) {
                  return 'يرجى إدخال مبلغ صحيح';
                }
                final total = double.tryParse(_totalAmountController.text);
                if (total != null && remaining > total) {
                  return 'المبلغ المتبقي لا يمكن أن يتجاوز الإجمالي';
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.space4),

            // Monthly Payment
            TextFormField(
              controller: _monthlyPaymentController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[\d.]')),
              ],
              decoration: const InputDecoration(
                labelText: 'القسط الشهري',
                hintText: '0.00',
                prefixIcon: Icon(Icons.payment_rounded),
                suffixText: 'ج.م',
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'يرجى إدخال قيمة القسط الشهري';
                }
                final payment = double.tryParse(value);
                if (payment == null || payment <= 0) {
                  return 'يرجى إدخال قسط صحيح';
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.space4),

            Row(
              children: [
                // Total Installments
                Expanded(
                  child: TextFormField(
                    controller: _installmentsController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: const InputDecoration(
                      labelText: 'عدد الأقساط الكلي',
                      hintText: '12',
                      prefixIcon: Icon(Icons.numbers_rounded),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'يرجى إدخال عدد الأقساط';
                      }
                      final val = int.tryParse(value);
                      if (val == null || val <= 0) {
                        return 'عدد غير صحيح';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: AppSpacing.space4),
                // Due Day of Month
                Expanded(
                  child: TextFormField(
                    controller: _dayController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      _DayInputFormatter(),
                    ],
                    decoration: const InputDecoration(
                      labelText: 'يوم الاستحقاق الشهري',
                      hintText: '15',
                      prefixIcon: Icon(Icons.calendar_today_rounded),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'يرجى إدخال يوم الاستحقاق';
                      }
                      final day = int.tryParse(value);
                      if (day == null || day < 1 || day > 31) {
                        return 'يوم غير صحيح (1-31)';
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.space4),

            // Interest Rate
            TextFormField(
              controller: _interestController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[\d.]')),
              ],
              decoration: const InputDecoration(
                labelText: 'نسبة الفائدة السنوية ٪ (اختياري)',
                hintText: '0.00',
                prefixIcon: Icon(Icons.percent_rounded),
                suffixText: '٪',
              ),
              validator: (value) {
                if (value != null && value.isNotEmpty) {
                  final rate = double.tryParse(value);
                  if (rate == null || rate < 0) {
                    return 'يرجى إدخال نسبة صحيحة';
                  }
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.space8),

            // Submit Button
            SizedBox(
              height: 56,
              child: ElevatedButton(
                onPressed: _submit,
                child: const Text('حفظ الدين / القسط'),
              ),
            ),
            const SizedBox(height: AppSpacing.space8),
          ],
        ),
      ),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final total = double.parse(_totalAmountController.text);
    final remaining = double.parse(_remainingAmountController.text);
    final monthly = double.parse(_monthlyPaymentController.text);
    final totalInst = int.parse(_installmentsController.text);
    
    // Estimate paid installments based on payments made:
    // (Total - Remaining) / (Total / TotalInstallments)
    double paidAmt = total - remaining;
    double avgInstallment = total / totalInst;
    int estPaid = avgInstallment > 0 ? (paidAmt / avgInstallment).round() : 0;
    if (estPaid > totalInst) estPaid = totalInst;

    final debt = DebtEntity(
      id: 0, // Auto-generated
      name: _nameController.text.trim(),
      totalAmount: total,
      remainingAmount: remaining,
      monthlyPayment: monthly,
      totalInstallments: totalInst,
      paidInstallments: estPaid,
      interestRate: _interestController.text.isEmpty
          ? 0.0
          : double.parse(_interestController.text),
      dueDayOfMonth: int.parse(_dayController.text),
      status: remaining <= 0 ? DebtStatus.completed : DebtStatus.active,
      startDate: DateTime.now(),
    );

    context.read<DebtsCubit>().addDebt(debt);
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
