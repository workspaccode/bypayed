import 'package:bypayed/core/di/injection_container.dart';
import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_radius.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/core/theme/app_text_styles.dart';
import 'package:bypayed/features/goals/domain/entities/goal_contribution_entity.dart';
import 'package:bypayed/features/goals/domain/entities/goal_entity.dart';
import 'package:bypayed/features/goals/domain/repositories/goal_repository.dart';
import 'package:bypayed/features/goals/presentation/cubit/goals_cubit.dart';
import 'package:bypayed/features/goals/presentation/cubit/goals_state.dart';
import 'package:bypayed/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class GoalDetailPage extends StatefulWidget {
  final int goalId;

  const GoalDetailPage({
    super.key,
    required this.goalId,
  });

  @override
  State<GoalDetailPage> createState() => _GoalDetailPageState();
}

class _GoalDetailPageState extends State<GoalDetailPage> {
  final _repository = sl<GoalRepository>();
  List<GoalContributionEntity> _contributions = [];
  bool _loadingContributions = true;

  @override
  void initState() {
    super.initState();
    _loadContributionHistory();
  }

  Future<void> _loadContributionHistory() async {
    setState(() => _loadingContributions = true);
    try {
      final list = await _repository.getContributions(widget.goalId);
      if (mounted) {
        setState(() {
          _contributions = list;
          _loadingContributions = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _loadingContributions = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<GoalsCubit, GoalsState>(
      listener: (context, state) {
        if (state.status == GoalsStatus.loaded) {
          _loadContributionHistory();
        }
      },
      child: BlocBuilder<GoalsCubit, GoalsState>(
        builder: (context, state) {
          final l10n = AppLocalizations.of(context)!;
          if (state.status == GoalsStatus.loading && _loadingContributions) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          final match = state.goals.where((g) => g.id == widget.goalId).toList();
          if (match.isEmpty) {
            return Scaffold(
              appBar: AppBar(),
              body: Center(child: Text(l10n.goalNotFound)),
            );
          }
          final goal = match.first;
          final color = Color(int.parse('0xFF${goal.colorHex}'));

          return Scaffold(
            backgroundColor: AppColors.background,
            appBar: AppBar(
              title: Text(goal.name),
              actions: [
                IconButton(
                  onPressed: () => _showDeleteDialog(goal),
                  icon: const Icon(Icons.delete_outline_rounded, color: Colors.red),
                ),
              ],
            ),
            body: ListView(
              padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
              children: [
                // Top Goal Progress Summary Card
                _buildGoalHeaderCard(goal, color),
                const SizedBox(height: AppSpacing.space5),

                // Actions: contribute, accelerate
                if (goal.status == GoalStatus.active) ...[
                  _buildGoalActions(goal, color),
                  const SizedBox(height: AppSpacing.space5),
                ],

                // Contribution History
                _buildContributionHistorySection(color),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildGoalHeaderCard(GoalEntity goal, Color color) {
    final l10n = AppLocalizations.of(context)!;
    final progress = goal.progressPercentage;
    final remainingMonths = goal.estimatedMonthsToComplete(goal.monthlyAllocation);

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
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(color: color.withValues(alpha: 0.1), shape: BoxShape.circle),
                    child: Text(goal.icon, style: const TextStyle(fontSize: 20)),
                  ),
                  const SizedBox(width: AppSpacing.space2),
                  Text(
                    _getGoalTypeName(context, goal.type),
                    style: AppTextStyles.body.copyWith(color: AppColors.mutedForeground),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: goal.status == GoalStatus.completed
                      ? Colors.green.withValues(alpha: 0.1)
                      : color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppRadius.full),
                ),
                child: Text(
                  _getGoalStatusName(context, goal.status),
                  style: AppTextStyles.caption.copyWith(
                    color: goal.status == GoalStatus.completed ? Colors.green : color,
                    fontWeight: FontWeight.w700,
                  ),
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
                      l10n.amountSavedSoFar,
                      style: AppTextStyles.caption.copyWith(color: AppColors.mutedForeground),
                    ),
                    Text(
                      '${goal.currentAmount.toStringAsFixed(2)} ${l10n.egp}',
                      style: AppTextStyles.display.copyWith(
                        fontSize: 28,
                        color: AppColors.foreground,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.space2),
                    Text(
                      l10n.outOfTotalTarget(goal.targetAmount.toStringAsFixed(0), l10n.egp),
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
                        goal.status == GoalStatus.completed ? Colors.green : color,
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

          _buildDetailRow(l10n.monthlyAllocation, '${goal.monthlyAllocation.toStringAsFixed(0)} ${l10n.egpPerMonth}'),
          _buildDetailRow(l10n.remainingToGoal, '${goal.remainingAmount.toStringAsFixed(0)} ${l10n.egp}'),
          _buildDetailRow(
            l10n.deductionMethod,
            goal.isAutoDeduct ? l10n.autoDeductAtSalary : l10n.manualContribution,
          ),
          if (remainingMonths != null)
            _buildDetailRow(l10n.monthsRemaining, l10n.monthsRemainingVal(remainingMonths.toString())),
          if (goal.deadline != null)
            _buildDetailRow(l10n.finalTargetDeadline, _formatDate(goal.deadline!)),
          _buildDetailRow(l10n.currentGoalPriority, l10n.priorityVal(goal.priority.toString())),
        ],
      ),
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

  String _getGoalStatusName(BuildContext context, GoalStatus status) {
    final l10n = AppLocalizations.of(context)!;
    switch (status) {
      case GoalStatus.active:
        return l10n.goalStatusActive;
      case GoalStatus.completed:
        return l10n.goalStatusCompleted;
      case GoalStatus.paused:
        return l10n.goalStatusPaused;
    }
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

  Widget _buildGoalActions(GoalEntity goal, Color color) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        Row(
          children: [
            // Standard Deposit/Contribute
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => _showContributeDialog(goal, color),
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                icon: const Icon(Icons.add_moderator_rounded),
                label: Text(l10n.addManualContribution),
              ),
            ),
            const SizedBox(width: AppSpacing.space3),
            // Standard Accelerate/Boost
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _showAccelerateDialog(goal, color),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: BorderSide(color: color),
                  foregroundColor: color,
                ),
                icon: const Icon(Icons.offline_bolt_rounded),
                label: Text(l10n.accelerateGoal),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildContributionHistorySection(Color color) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.contributionHistory,
          style: AppTextStyles.headline.copyWith(color: AppColors.foreground),
        ),
        const SizedBox(height: AppSpacing.space3),
        if (_loadingContributions)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.space5),
              child: CircularProgressIndicator(),
            ),
          )
        else if (_contributions.isEmpty)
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
                l10n.noContributionsYet,
                style: AppTextStyles.body.copyWith(color: AppColors.mutedForeground),
              ),
            ),
          )
        else
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _contributions.length,
            itemBuilder: (context, index) {
              final contribution = _contributions[index];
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
                                color: color.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(AppRadius.sm),
                              ),
                              child: Text(
                                _getContributionSourceLabel(context, contribution.source),
                                style: AppTextStyles.caption.copyWith(
                                  color: color,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.space2),
                            Text(
                              _formatDate(contribution.date),
                              style: AppTextStyles.caption.copyWith(color: AppColors.mutedForeground),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Text(
                      '+${contribution.amount.toStringAsFixed(0)} ${l10n.egp}',
                      style: AppTextStyles.body.copyWith(
                        color: Colors.green,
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

  void _showContributeDialog(GoalEntity goal, Color color) {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.manualContributionTitle),
        content: Form(
          key: formKey,
          child: TextFormField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[\d.]'))],
            decoration: InputDecoration(
              labelText: l10n.amountToSave,
              suffixText: l10n.egp,
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return l10n.pleaseEnterAmount;
              }
              final amount = double.tryParse(value);
              if (amount == null || amount <= 0) {
                return l10n.pleaseEnterValidAmount;
              }
              if (amount > goal.remainingAmount) {
                return l10n.amountExceedsRemaining;
              }
              return null;
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              if (!formKey.currentState!.validate()) return;
              final amount = double.parse(controller.text);
              Navigator.pop(ctx);
              context.read<GoalsCubit>().contributeToGoal(goal.id, amount, 'manual');
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(l10n.contributionSuccess)),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: color),
            child: Text(l10n.depositSavings),
          ),
        ],
      ),
    );
  }

  void _showAccelerateDialog(GoalEntity goal, Color color) {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.accelerateGoalTitle),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.accelerateGoalDesc,
                style: AppTextStyles.caption.copyWith(color: AppColors.mutedForeground),
              ),
              const SizedBox(height: AppSpacing.space3),
              TextFormField(
                controller: controller,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[\d.]'))],
                decoration: InputDecoration(
                  labelText: l10n.requiredMonthlyIncrease,
                  suffixText: l10n.egpMonthly,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return l10n.pleaseEnterIncreaseAmount;
                  }
                  final amount = double.tryParse(value);
                  if (amount == null || amount <= 0) {
                    return l10n.pleaseEnterValidAmount;
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              if (!formKey.currentState!.validate()) return;
              final amount = double.parse(controller.text);
              Navigator.pop(ctx);
              context.read<GoalsCubit>().accelerateGoal(goal.id, amount);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(l10n.accelerationSuccess)),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: color),
            child: Text(l10n.activateAcceleration),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(GoalEntity goal) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteGoalTitle),
        content: Text(l10n.deleteGoalConfirm(goal.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              context.read<GoalsCubit>().deleteGoal(goal.id);
              context.pop(); // return to list page
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(l10n.deleteGoalSuccess)),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text(l10n.confirmDelete),
          ),
        ],
      ),
    );
  }

  String _getContributionSourceLabel(BuildContext context, String source) {
    final l10n = AppLocalizations.of(context)!;
    switch (source) {
      case 'salary_auto':
        return l10n.sourceSalaryAuto;
      case 'rollover':
        return l10n.sourceRollover;
      case 'manual':
      default:
        return l10n.sourceManual;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.year}/${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}';
  }
}
