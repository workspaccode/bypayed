import 'package:bypayed/core/constants/app_routes.dart';
import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_radius.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/core/theme/app_text_styles.dart';
import 'package:bypayed/features/goals/domain/entities/goal_entity.dart';
import 'package:bypayed/features/goals/domain/entities/priority_score.dart';
import 'package:bypayed/features/goals/presentation/cubit/goals_cubit.dart';
import 'package:bypayed/features/goals/presentation/cubit/goals_state.dart';
import 'package:bypayed/features/goals/presentation/widgets/goal_bucket_card.dart';
import 'package:bypayed/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class GoalsPage extends StatefulWidget {
  const GoalsPage({super.key});

  @override
  State<GoalsPage> createState() => _GoalsPageState();
}

class _GoalsPageState extends State<GoalsPage> with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    context.read<GoalsCubit>().loadGoals();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(l10n.savingGoals),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.mutedForeground,
          indicatorColor: AppColors.primary,
          tabs: [
            Tab(text: '📂 ${l10n.goalsTab}'),
            Tab(text: '⚖️ ${l10n.priorityTab}'),
          ],
        ),
      ),
      body: BlocBuilder<GoalsCubit, GoalsState>(
        builder: (context, state) {
          if (state.status == GoalsStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == GoalsStatus.error) {
            return Center(
              child: Text(
                state.errorMessage ?? l10n.errorLoadingData,
                style: AppTextStyles.body.copyWith(color: Colors.red),
              ),
            );
          }

          if (state.goals.isEmpty) {
            return _buildEmptyState();
          }

          return Column(
            children: [
              // Overallocation warning banner
              if (state.isOverAllocated) _buildOverAllocatedBanner(state),

              // Income Allocation Summary Card
              _buildAllocationSummary(state),

              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    // Tab 1: Grid of Goals
                    _buildGoalsGrid(state),

                    // Tab 2: Reorderable List view of priorities
                    _buildPriorityMatrix(state),
                  ],
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(AppRoutes.addGoal),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add_rounded),
      ),
    );
  }

  Widget _buildOverAllocatedBanner(GoalsState state) {
    final l10n = AppLocalizations.of(context)!;
    final excess = state.totalAllocated - state.availableForGoals;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.space4, vertical: AppSpacing.space3),
      color: Colors.orange.withValues(alpha: 0.15),
      child: Row(
        children: [
          const Icon(Icons.warning_amber_rounded, color: Colors.orange),
          const SizedBox(width: AppSpacing.space2),
          Expanded(
            child: Text(
              l10n.goalAllocationExceedsIncome(excess.toStringAsFixed(0), l10n.egp),
              style: AppTextStyles.caption.copyWith(
                color: Colors.orange[800],
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAllocationSummary(GoalsState state) {
    final l10n = AppLocalizations.of(context)!;
    final percentage = state.availableForGoals > 0 ? (state.totalAllocated / state.availableForGoals) : 0.0;
    return Container(
      margin: const EdgeInsets.all(AppSpacing.screenHorizontal),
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
              Text(
                l10n.allocatedSavingsGoals,
                style: AppTextStyles.caption.copyWith(color: AppColors.mutedForeground),
              ),
              Text(
                l10n.availableForGoalsLabel(state.availableForGoals.toStringAsFixed(0), l10n.egp),
                style: AppTextStyles.caption.copyWith(color: AppColors.mutedForeground, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.space2),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${state.totalAllocated.toStringAsFixed(0)} ${l10n.egp}',
                style: AppTextStyles.headline.copyWith(fontSize: 20, color: AppColors.foreground),
              ),
              Text(
                l10n.percentageOfAvailableSurplus((percentage * 100).toStringAsFixed(0)),
                style: AppTextStyles.caption.copyWith(
                  fontWeight: FontWeight.w700,
                  color: state.isOverAllocated ? Colors.orange : AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.space2),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.sm),
            child: LinearProgressIndicator(
              value: percentage.clamp(0.0, 1.0),
              backgroundColor: AppColors.muted,
              valueColor: AlwaysStoppedAnimation<Color>(
                state.isOverAllocated ? Colors.orange : AppColors.primary,
              ),
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGoalsGrid(GoalsState state) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenHorizontal),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppSpacing.space3,
        mainAxisSpacing: AppSpacing.space3,
        childAspectRatio: 1.1,
      ),
      itemCount: state.goals.length,
      itemBuilder: (context, index) {
        final goal = state.goals[index];
        return GoalBucketCard(
          goal: goal,
          onTap: () => context.push(
            '${AppRoutes.goalDetail}/${goal.id}',
            extra: goal,
          ),
        );
      },
    );
  }

  Widget _buildPriorityMatrix(GoalsState state) {
    final l10n = AppLocalizations.of(context)!;
    final activeGoals = state.goals.where((g) => g.status == GoalStatus.active).toList();
    if (activeGoals.isEmpty) {
      return Center(
        child: Text(
          l10n.noActiveGoalsToRank,
          style: AppTextStyles.body.copyWith(color: AppColors.mutedForeground),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenHorizontal, vertical: 8),
          child: Text(
            l10n.dragGoalsToReorder,
            style: AppTextStyles.caption.copyWith(color: AppColors.mutedForeground),
          ),
        ),
        Expanded(
          child: ReorderableListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenHorizontal),
            itemCount: activeGoals.length,
            // ignore: deprecated_member_use
            onReorder: (oldIndex, newIndex) {
              if (newIndex > oldIndex) newIndex -= 1;
              final list = List<GoalEntity>.from(activeGoals);
              final item = list.removeAt(oldIndex);
              list.insert(newIndex, item);
              
              final orderedIds = list.map((g) => g.id).toList();
              context.read<GoalsCubit>().reorderPriorities(orderedIds);
            },
            itemBuilder: (context, index) {
              final goal = activeGoals[index];
              final scoreObj = state.priorityScores.firstWhere(
                (s) => s.goalId == goal.id,
                orElse: () => PriorityScore(goalId: goal.id, goalName: goal.name, score: 0.0, suggestedBoost: 0.0),
              );
              return Container(
                key: ValueKey(goal.id),
                margin: const EdgeInsets.only(bottom: AppSpacing.space2),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(color: AppColors.border),
                ),
                child: ListTile(
                  leading: Text(goal.icon, style: const TextStyle(fontSize: 24)),
                  title: Text(goal.name, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700)),
                  subtitle: Text(l10n.priorityStrengthScore(scoreObj.score.toStringAsFixed(0))),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primary10,
                          borderRadius: BorderRadius.circular(AppRadius.full),
                        ),
                        child: Text(
                          l10n.priorityRank((index + 1).toString()),
                          style: AppTextStyles.caption.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w700,
                            fontSize: 10,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.space2),
                      const Icon(Icons.drag_indicator_rounded, color: Colors.grey),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('⭐', style: TextStyle(fontSize: 64)),
          const SizedBox(height: AppSpacing.space4),
          Text(
            l10n.noGoalsYet,
            style: AppTextStyles.headline.copyWith(color: AppColors.foreground),
          ),
          const SizedBox(height: AppSpacing.space2),
          Text(
            l10n.goalsEmptyHint,
            textAlign: TextAlign.center,
            style: AppTextStyles.body.copyWith(color: AppColors.mutedForeground),
          ),
          const SizedBox(height: AppSpacing.space6),
          ElevatedButton.icon(
            onPressed: () => context.push(AppRoutes.addGoal),
            icon: const Icon(Icons.add_rounded),
            label: Text(l10n.createGoal),
          ),
        ],
      ),
    );
  }
}
