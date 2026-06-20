import 'package:bypayed/core/constants/app_routes.dart';
import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_radius.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/core/theme/app_text_styles.dart';
import 'package:bypayed/features/salary_ritual/domain/entities/distribution_result.dart';
import 'package:bypayed/features/salary_ritual/presentation/cubit/salary_ritual_cubit.dart';
import 'package:bypayed/features/salary_ritual/presentation/cubit/salary_ritual_state.dart';
import 'package:bypayed/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SalaryRitualPage extends StatefulWidget {
  const SalaryRitualPage({super.key});

  @override
  State<SalaryRitualPage> createState() => _SalaryRitualPageState();
}

class _SalaryRitualPageState extends State<SalaryRitualPage> {
  final _boostController = TextEditingController();
  double _extraBoost = 0.0;

  @override
  void initState() {
    super.initState();
    context.read<SalaryRitualCubit>().calculateDistribution();
  }

  @override
  void dispose() {
    _boostController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(l10n.salaryRitual),
      ),
      body: BlocConsumer<SalaryRitualCubit, SalaryRitualState>(
        listener: (context, state) {
          if (state.status == SalaryRitualStatus.success) {
            _showSuccessDialog();
          }
        },
        builder: (context, state) {
          if (state.status == SalaryRitualStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == SalaryRitualStatus.error) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: AppColors.destructive),
                  const SizedBox(height: 12),
                  Text(state.errorMessage ?? l10n.errorOccurred),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => context.read<SalaryRitualCubit>().calculateDistribution(extraSavingsBoost: _extraBoost),
                    child: Text(l10n.retry),
                  ),
                ],
              ),
            );
          }

          final dist = state.distribution;
          if (dist == null) {
            return Center(child: Text(l10n.noIncomeDetailsAvailable));
          }

          return ListView(
            padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
            children: [
              // Ritual Intro
              Text(
                l10n.salaryRitualIntro,
                style: AppTextStyles.headline.copyWith(fontSize: 20, color: AppColors.foreground),
              ),
              const SizedBox(height: 2),
              Text(
                l10n.salaryRitualSubtitle,
                style: AppTextStyles.body.copyWith(color: AppColors.mutedForeground),
              ),
              const SizedBox(height: AppSpacing.space5),

              // Steps Layout
              _buildStepCard(
                stepNumber: '1',
                title: l10n.stepTotalIncome,
                amount: dist.totalIncome,
                color: AppColors.success,
                child: Text(l10n.stepTotalIncomeDesc),
              ),
              _buildConnector(),

              _buildStepCard(
                stepNumber: '2',
                title: l10n.stepDebts,
                amount: dist.totalDebts,
                color: AppColors.destructive,
                child: dist.debtDetails.isEmpty
                    ? Text(l10n.noDebts)
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: dist.debtDetails.map((debt) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 4.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('• ${debt.name}', style: const TextStyle(fontSize: 12)),
                                Text('${debt.monthlyPayment.toStringAsFixed(0)} ${l10n.egp}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
              ),
              _buildConnector(),

              _buildStepCard(
                stepNumber: '3',
                title: l10n.stepSupplies,
                amount: dist.totalSupplies,
                color: Colors.purple,
                child: dist.supplyDetails.isEmpty
                    ? Text(l10n.noSuppliesAuto)
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: dist.supplyDetails.map((sup) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 4.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('• ${sup.name}', style: const TextStyle(fontSize: 12)),
                                Text('${sup.cost.toStringAsFixed(0)} ${l10n.egp}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
              ),
              _buildConnector(),

              _buildStepCard(
                stepNumber: '4',
                title: l10n.stepGoals,
                amount: dist.totalGoals,
                color: AppColors.primary,
                child: dist.goalDetails.isEmpty
                    ? Text(l10n.noGoalsAuto)
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: dist.goalDetails.map((goal) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 4.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('${goal.icon} ${goal.name}', style: const TextStyle(fontSize: 12)),
                                Text('${goal.monthlyAllocation.toStringAsFixed(0)} ${l10n.egp}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
              ),
              _buildConnector(),

              // Extra Savings Boost
              _buildExtraSavingsCard(dist),
              _buildConnector(),

              // Final Distribution result
              _buildResultCard(dist),

              const SizedBox(height: AppSpacing.space6),

              // Action button
              SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    context.read<SalaryRitualCubit>().confirmDistribution();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.primaryForeground,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.lg),
                    ),
                  ),
                  child: Text(
                    l10n.confirmSalaryDistribution,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.space8),
            ],
          );
        },
      ),
    );
  }

  Widget _buildStepCard({
    required String stepNumber,
    required String title,
    required double amount,
    required Color color,
    required Widget child,
  }) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.space4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    stepNumber,
                    style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(
                  '${amount.toStringAsFixed(0)} ${l10n.egp}',
                  style: AppTextStyles.bodyLarge.copyWith(color: color, fontWeight: FontWeight.w800),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.space3),
            Divider(color: AppColors.border.withValues(alpha: 0.5), height: 1),
            const SizedBox(height: AppSpacing.space3),
            DefaultTextStyle(
              style: AppTextStyles.caption.copyWith(color: AppColors.mutedForeground),
              child: child,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConnector() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 26),
      width: 2,
      height: 16,
      color: AppColors.border,
    );
  }

  Widget _buildExtraSavingsCard(DistributionResult dist) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.space4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.primary10,
                    shape: BoxShape.circle,
                  ),
                  child: const Text(
                    '5',
                    style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.stepExtraSavings,
                    style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(
                  '${_extraBoost.toStringAsFixed(0)} ${l10n.egp}',
                  style: AppTextStyles.bodyLarge.copyWith(color: AppColors.primary, fontWeight: FontWeight.w800),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.space3),
            Text(
              l10n.stepExtraSavingsDesc,
              style: const TextStyle(fontSize: 11, color: AppColors.mutedForeground),
            ),
            const SizedBox(height: AppSpacing.space3),
            TextFormField(
              controller: _boostController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(
                labelText: l10n.extraSavingsLabel,
                suffixText: l10n.egp,
                prefixIcon: const Icon(Icons.bolt_rounded, color: AppColors.primary),
              ),
              onChanged: (val) {
                final double? parsed = double.tryParse(val);
                setState(() {
                  _extraBoost = parsed ?? 0.0;
                });
                context.read<SalaryRitualCubit>().calculateDistribution(extraSavingsBoost: _extraBoost);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultCard(DistributionResult dist) {
    final l10n = AppLocalizations.of(context)!;
    final isNegative = dist.freeBalance < 0;

    return Container(
      decoration: BoxDecoration(
        color: isNegative ? Colors.red.withValues(alpha: 0.05) : AppColors.secondary,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: isNegative ? AppColors.destructive : AppColors.primary),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.space4),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.freeBalanceRemaining,
                  style: AppTextStyles.body.copyWith(
                    color: isNegative ? AppColors.destructive : AppColors.secondaryForeground,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${dist.freeBalance.toStringAsFixed(0)} ${l10n.egp}',
                  style: AppTextStyles.headline.copyWith(
                    color: isNegative ? AppColors.destructive : AppColors.secondaryForeground,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.suggestedDailyBudget,
                  style: AppTextStyles.caption.copyWith(color: AppColors.mutedForeground),
                ),
                Text(
                  l10n.dailyBudgetUnit(dist.dailyBudget.toStringAsFixed(0), l10n.egp),
                  style: AppTextStyles.body.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isNegative ? AppColors.destructive : AppColors.foreground,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showSuccessDialog() {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        final dist = context.read<SalaryRitualCubit>().state.distribution;
        final dailyBudgetStr = dist != null ? '${dist.dailyBudget.toStringAsFixed(0)} ${l10n.egp}' : '0 ${l10n.egp}';

        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
          title: Text(l10n.ritualSuccessTitle, textAlign: TextAlign.center),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('✨', style: TextStyle(fontSize: 48)),
              const SizedBox(height: AppSpacing.space3),
              Text(
                l10n.ritualSuccessDesc,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.space4),
              Container(
                padding: const EdgeInsets.all(AppSpacing.space3),
                decoration: BoxDecoration(
                  color: AppColors.secondary,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(l10n.suggestedDailyBudgetLabel, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(dailyBudgetStr, style: const TextStyle(color: AppColors.secondaryForeground, fontWeight: FontWeight.w900)),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Dismiss dialog
                  Navigator.of(context).pop();
                  // Go back to main layout (home page)
                  context.go(AppRoutes.main);
                },
                child: Text(l10n.backToHome),
              ),
            ),
          ],
        );
      },
    );
  }
}
