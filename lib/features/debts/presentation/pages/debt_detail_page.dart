import 'package:bypayed/core/di/injection_container.dart';
import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_radius.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/core/theme/app_text_styles.dart';
import 'package:bypayed/features/debts/domain/entities/debt_entity.dart';
import 'package:bypayed/features/debts/domain/entities/installment_payment_entity.dart';
import 'package:bypayed/features/debts/domain/repositories/debt_repository.dart';
import 'package:bypayed/features/debts/presentation/cubit/debts_cubit.dart';
import 'package:bypayed/features/debts/presentation/cubit/debts_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class DebtDetailPage extends StatefulWidget {
  final int debtId;

  const DebtDetailPage({
    super.key,
    required this.debtId,
  });

  @override
  State<DebtDetailPage> createState() => _DebtDetailPageState();
}

class _DebtDetailPageState extends State<DebtDetailPage> {
  final _repository = sl<DebtRepository>();
  List<InstallmentPaymentEntity> _payments = [];
  bool _loadingPayments = true;

  @override
  void initState() {
    super.initState();
    _loadPaymentHistory();
  }

  Future<void> _loadPaymentHistory() async {
    setState(() => _loadingPayments = true);
    try {
      final payments = await _repository.getPaymentsForDebt(widget.debtId);
      if (mounted) {
        setState(() {
          _payments = payments;
          _loadingPayments = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _loadingPayments = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<DebtsCubit, DebtsState>(
      listener: (context, state) {
        if (state is DebtsLoaded) {
          // Re-load payment history and refresh detail on update
          _loadPaymentHistory();
        }
      },
      child: BlocBuilder<DebtsCubit, DebtsState>(
        builder: (context, state) {
          if (state is DebtsLoading && _loadingPayments) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          if (state is DebtsLoaded) {
            // Find the current debt from all debts
            final debtList = state.allDebts.where((d) => d.id == widget.debtId).toList();
            if (debtList.isEmpty) {
              return Scaffold(
                appBar: AppBar(),
                body: const Center(child: Text('هذا القسط غير موجود')),
              );
            }
            final debt = debtList.first;
            final insights = state.earlyPayoffInsights[debt.id] ?? [];

            return Scaffold(
              backgroundColor: AppColors.background,
              appBar: AppBar(
                title: Text(debt.name),
                actions: [
                  IconButton(
                    onPressed: () => _showDeleteDialog(debt),
                    icon: const Icon(Icons.delete_outline_rounded, color: Colors.red),
                  ),
                ],
              ),
              body: ListView(
                padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
                children: [
                  // Progress Card
                  _buildProgressCard(debt),
                  const SizedBox(height: AppSpacing.space5),

                  // Actions
                  if (debt.status == DebtStatus.active) ...[
                    _buildPaymentActions(debt),
                    const SizedBox(height: AppSpacing.space5),
                  ],

                  // Early Payoff Insights
                  if (debt.status == DebtStatus.active && insights.isNotEmpty) ...[
                    _buildEarlyPayoffInsights(insights),
                    const SizedBox(height: AppSpacing.space5),
                  ],

                  // Payment History
                  _buildPaymentHistorySection(),
                ],
              ),
            );
          }

          return Scaffold(
            appBar: AppBar(),
            body: Center(
              child: Text(
                state is DebtsError ? state.message : 'خطأ غير معروف',
                style: AppTextStyles.body,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProgressCard(DebtEntity debt) {
    final progress = debt.progress;
    return Container(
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
                'حالة القسط',
                style: AppTextStyles.body.copyWith(color: AppColors.mutedForeground),
              ),
              Text(
                debt.status.arabicName,
                style: AppTextStyles.body.copyWith(
                  color: debt.status == DebtStatus.completed
                      ? Colors.green
                      : AppColors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.space4),

          // Circle indicator + Main Balance
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'المبلغ المتبقي',
                      style: AppTextStyles.caption.copyWith(color: AppColors.mutedForeground),
                    ),
                    Text(
                      '${debt.remainingAmount.toStringAsFixed(2)} ج.م',
                      style: AppTextStyles.display.copyWith(
                        fontSize: 28,
                        color: AppColors.foreground,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.space2),
                    Text(
                      'من إجمالي: ${debt.totalAmount.toStringAsFixed(0)} ج.م',
                      style: AppTextStyles.caption.copyWith(color: AppColors.mutedForeground),
                    ),
                  ],
                ),
              ),
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 72,
                    height: 72,
                    child: CircularProgressIndicator(
                      value: progress,
                      backgroundColor: AppColors.muted,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        debt.status == DebtStatus.completed ? Colors.green : AppColors.primary,
                      ),
                      strokeWidth: 8,
                    ),
                  ),
                  Text(
                    '${(progress * 100).toStringAsFixed(0)}٪',
                    style: AppTextStyles.headline.copyWith(fontSize: 16),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.space4),
          const Divider(),
          const SizedBox(height: AppSpacing.space4),

          // Detailed properties
          _buildDetailRow('قيمة القسط الشهري', '${debt.monthlyPayment.toStringAsFixed(0)} ج.م'),
          _buildDetailRow('عدد الأقساط الكلي', '${debt.totalInstallments} قسط'),
          _buildDetailRow('الأقساط المدفوعة', '${debt.paidInstallments} قسط'),
          _buildDetailRow('الأقساط المتبقية', '${debt.remainingInstallments} قسط'),
          if (debt.interestRate > 0)
            _buildDetailRow('نسبة الفائدة السنوية', '${debt.interestRate.toStringAsFixed(2)}٪'),
          _buildDetailRow('يوم الاستحقاق الشهري', 'يوم ${debt.dueDayOfMonth} في الشهر'),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.space3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.body.copyWith(color: AppColors.mutedForeground)),
          Text(value, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildPaymentActions(DebtEntity debt) {
    return Row(
      children: [
        // Standard Installment Payment
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () => _payStandardInstallment(debt),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            icon: const Icon(Icons.check_circle_outline_rounded),
            label: const Text('تسجيل قسط شهري'),
          ),
        ),
        const SizedBox(width: AppSpacing.space3),
        // Extra Payment
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => _showExtraPaymentDialog(debt),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              side: BorderSide(color: AppColors.primary),
              foregroundColor: AppColors.primary,
            ),
            icon: const Icon(Icons.add_circle_outline_rounded),
            label: const Text('دفع مبلغ إضافي'),
          ),
        ),
      ],
    );
  }

  Widget _buildEarlyPayoffInsights(List<dynamic> insights) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text('💡', style: TextStyle(fontSize: 20)),
            const SizedBox(width: AppSpacing.space2),
            Text(
              'الرؤى الذكية للتسديد المبكر',
              style: AppTextStyles.headline.copyWith(color: AppColors.foreground),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.space3),
        SizedBox(
          height: 120,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: insights.length,
            itemBuilder: (context, index) {
              final insight = insights[index];
              return Container(
                width: 260,
                margin: const EdgeInsets.only(left: AppSpacing.space3),
                padding: const EdgeInsets.all(AppSpacing.space4),
                decoration: BoxDecoration(
                  color: AppColors.primary10,
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'إذا دفعت +${insight.extraPaymentAmount.toStringAsFixed(0)} ج.م شهرياً:',
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'ستنتهي قبل موعدك بـ ${insight.monthsSaved} أشهر',
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.foreground,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (insight.interestSaved > 0)
                      Text(
                        'وتوفر ${insight.interestSaved.toStringAsFixed(0)} ج.م فوائد',
                        style: AppTextStyles.caption.copyWith(color: Colors.green, fontWeight: FontWeight.w600),
                      )
                    else
                      Text(
                        'تاريخ الانتهاء الجديد: ${_formatDate(insight.newEndDate)}',
                        style: AppTextStyles.caption.copyWith(color: AppColors.mutedForeground),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentHistorySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'سجل الدفعات',
          style: AppTextStyles.headline.copyWith(color: AppColors.foreground),
        ),
        const SizedBox(height: AppSpacing.space3),
        if (_loadingPayments)
          const Center(child: Padding(
            padding: EdgeInsets.all(AppSpacing.space5),
            child: CircularProgressIndicator(),
          ))
        else if (_payments.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.space6),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(color: AppColors.border),
            ),
            child: Center(
              child: Text(
                'لم يتم تسجيل أي دفعات بعد',
                style: AppTextStyles.body.copyWith(color: AppColors.mutedForeground),
              ),
            ),
          )
        else
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _payments.length,
            itemBuilder: (context, index) {
              final payment = _payments[index];
              return Container(
                margin: const EdgeInsets.only(bottom: AppSpacing.space2),
                padding: const EdgeInsets.all(AppSpacing.space3),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: payment.isExtra
                                    ? Colors.amber.withValues(alpha: 0.15)
                                    : AppColors.primary10,
                                borderRadius: BorderRadius.circular(AppRadius.sm),
                              ),
                              child: Text(
                                payment.isExtra ? 'دفعة إضافية' : 'قسط عادي',
                                style: AppTextStyles.caption.copyWith(
                                  color: payment.isExtra ? Colors.amber[800] : AppColors.primary,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.space2),
                            Text(
                              _formatDate(payment.paidDate),
                              style: AppTextStyles.caption.copyWith(color: AppColors.mutedForeground),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Text(
                      '-${payment.amount.toStringAsFixed(0)} ج.م',
                      style: AppTextStyles.body.copyWith(
                        color: Colors.red[400],
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
      ],
    );
  }

  void _payStandardInstallment(DebtEntity debt) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('تسجيل قسط شهري'),
        content: Text('هل متأكد من تسجيل دفعة بقيمة القسط الشهري (${debt.monthlyPayment.toStringAsFixed(0)} ج.م)؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              context.read<DebtsCubit>().payInstallment(
                    debtId: debt.id,
                    amount: debt.monthlyPayment,
                    isExtra: false,
                  );
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تم تسجيل القسط بنجاح')),
              );
            },
            child: const Text('تأكيد الدفع'),
          ),
        ],
      ),
    );
  }

  void _showExtraPaymentDialog(DebtEntity debt) {
    final controller = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('دفع مبلغ إضافي'),
        content: Form(
          key: formKey,
          child: TextFormField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[\d.]')),
            ],
            decoration: const InputDecoration(
              labelText: 'المبلغ الإضافي',
              suffixText: 'ج.م',
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'يرجى إدخال المبلغ';
              }
              final amount = double.tryParse(value);
              if (amount == null || amount <= 0) {
                return 'مبلغ غير صحيح';
              }
              if (amount > debt.remainingAmount) {
                return 'لا يمكن دفع مبلغ أكبر من المتبقي';
              }
              return null;
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              if (!formKey.currentState!.validate()) return;
              final amount = double.parse(controller.text);
              Navigator.pop(ctx);
              context.read<DebtsCubit>().payInstallment(
                    debtId: debt.id,
                    amount: amount,
                    isExtra: true,
                  );
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تم تسجيل الدفعة الإضافية بنجاح')),
              );
            },
            child: const Text('تسجيل الدفع'),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(DebtEntity debt) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('حذف القسط / الدين'),
        content: Text('هل أنت متأكد من حذف "${debt.name}" نهائياً وسجل الدفعات التابع له؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              context.read<DebtsCubit>().deleteDebt(debt.id);
              context.pop(); // return to list page
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تم حذف الدين بنجاح')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('تأكيد الحذف'),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.year}/${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}';
  }
}
