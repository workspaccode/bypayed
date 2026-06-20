import 'package:bypayed/core/constants/app_routes.dart';
import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_radius.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/core/theme/app_text_styles.dart';
import 'package:bypayed/features/goals/domain/entities/goal_entity.dart';
import 'package:bypayed/features/goals/presentation/cubit/goals_cubit.dart';
import 'package:bypayed/features/goals/presentation/cubit/goals_state.dart';
import 'package:bypayed/features/supplies/domain/entities/supply_entity.dart';
import 'package:bypayed/features/supplies/presentation/cubit/supplies_cubit.dart';
import 'package:bypayed/features/supplies/presentation/cubit/supplies_state.dart';
import 'package:bypayed/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SuppliesPage extends StatefulWidget {
  const SuppliesPage({super.key});

  @override
  State<SuppliesPage> createState() => _SuppliesPageState();
}

class _SuppliesPageState extends State<SuppliesPage> with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    context.read<SuppliesCubit>().loadSupplies();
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
        title: Text(l10n.suppliesTitle),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.mutedForeground,
          indicatorColor: AppColors.primary,
          tabs: [
            Tab(text: '👤 ${l10n.personal}'),
            Tab(text: '💼 ${l10n.work}'),
            Tab(text: '🏠 ${l10n.homeCategory}'),
          ],
        ),
      ),
      body: BlocBuilder<SuppliesCubit, SuppliesState>(
        builder: (context, state) {
          if (state.status == SuppliesStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == SuppliesStatus.error) {
            return Center(
              child: Text(
                state.errorMessage ?? l10n.errorLoadingData,
                style: AppTextStyles.body.copyWith(color: Colors.red),
              ),
            );
          }

          final personal = state.supplies.where((s) => s.category == SupplyCategory.personal).toList();
          final work = state.supplies.where((s) => s.category == SupplyCategory.work).toList();
          final home = state.supplies.where((s) => s.category == SupplyCategory.home).toList();

          return Column(
            children: [
              // Summary card for fixed expenses
              _buildSuppliesSummary(state),

              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildCategoryList(personal, SupplyCategory.personal),
                    _buildCategoryList(work, SupplyCategory.work),
                    _buildCategoryList(home, SupplyCategory.home),
                  ],
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(AppRoutes.addSupply),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add_rounded),
      ),
    );
  }

  Widget _buildSuppliesSummary(SuppliesState state) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      margin: const EdgeInsets.all(AppSpacing.screenHorizontal),
      padding: const EdgeInsets.all(AppSpacing.space4),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.autoDeductFixed,
                style: AppTextStyles.caption.copyWith(color: AppColors.mutedForeground),
              ),
              const SizedBox(height: 4),
              Text(
                '${state.totalAutoDeductCost.toStringAsFixed(0)} ${l10n.egp}',
                style: AppTextStyles.headline.copyWith(fontSize: 20, color: AppColors.foreground),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primary10,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.receipt_long_rounded, color: AppColors.primary),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryList(List<SupplyEntity> items, SupplyCategory category) {
    final l10n = AppLocalizations.of(context)!;
    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('🛒', style: TextStyle(fontSize: 48)),
            const SizedBox(height: AppSpacing.space3),
            Text(
              l10n.noSupplies,
              style: AppTextStyles.body.copyWith(color: AppColors.mutedForeground),
            ),
          ],
        ),
      );
    }

    return BlocBuilder<GoalsCubit, GoalsState>(
      builder: (context, goalsState) {
        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenHorizontal),
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];
            final linkedGoal = item.linkedGoalId != null
                ? goalsState.goals.where((g) => g.id == item.linkedGoalId).firstOrNull
                : null;

            return Dismissible(
              key: ValueKey(item.id),
              direction: DismissDirection.endToStart,
              confirmDismiss: (direction) async {
                return await _showDeleteConfirmDialog(item);
              },
              onDismissed: (direction) {
                context.read<SuppliesCubit>().deleteSupply(item.id);
              },
              background: Container(
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: AppColors.destructive,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: const Icon(Icons.delete_forever_rounded, color: Colors.white, size: 28),
              ),
              child: _buildSupplyCard(item, linkedGoal),
            );
          },
        );
      },
    );
  }

  Widget _buildSupplyCard(SupplyEntity item, GoalEntity? linkedGoal) {
    final hasNextDue = item.nextDueDate != null;
    final isOverdue = hasNextDue && item.nextDueDate!.isBefore(DateTime.now());
    final l10n = AppLocalizations.of(context)!;

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.space3),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.space4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        style: AppTextStyles.bodyLarge.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.foreground,
                        ),
                      ),
                      if (item.notes != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          item.notes!,
                          style: AppTextStyles.caption.copyWith(color: AppColors.mutedForeground),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.space3),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${item.cost.toStringAsFixed(0)} ${l10n.egp}',
                      style: AppTextStyles.bodyLarge.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.foreground,
                      ),
                    ),
                    Text(
                      _getRecurrenceText(item.recurrence),
                      style: AppTextStyles.caption.copyWith(color: AppColors.mutedForeground),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.space3),
            Divider(color: AppColors.border.withValues(alpha: 0.5), height: 1),
            const SizedBox(height: AppSpacing.space3),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      if (item.isAutoDeduct) ...[
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.primary10,
                            borderRadius: BorderRadius.circular(AppRadius.sm),
                          ),
                          child: Text(
                            l10n.autoDeductLabel,
                            style: AppTextStyles.caption.copyWith(
                              color: AppColors.primary,
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                      ],
                      if (linkedGoal != null) ...[
                        Expanded(
                          child: Text(
                            '${l10n.linkedGoal}: ${linkedGoal.icon} ${linkedGoal.name}',
                            style: AppTextStyles.caption.copyWith(
                              color: AppColors.mutedForeground,
                              fontSize: 10,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (hasNextDue) ...[
                  Text(
                    '${l10n.nextRenewal}: ${_formatDate(item.nextDueDate!)}',
                    style: AppTextStyles.caption.copyWith(
                      color: isOverdue ? AppColors.destructive : AppColors.mutedForeground,
                      fontWeight: isOverdue ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.space3),
                ],
                ElevatedButton(
                  onPressed: () {
                    context.read<SuppliesCubit>().markAsPaid(item.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(l10n.markPaidSuccess),
                        backgroundColor: AppColors.success,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    backgroundColor: isOverdue ? AppColors.destructive : AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                  ),
                  child: Text(l10n.payOrRenew, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _getRecurrenceText(SupplyRecurrence recurrence) {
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

  String _formatDate(DateTime date) {
    return '${date.year}/${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}';
  }

  Future<bool> _showDeleteConfirmDialog(SupplyEntity item) async {
    final l10n = AppLocalizations.of(context)!;
    final result = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(l10n.deleteSupply),
          content: Text(l10n.deleteSupplyConfirm),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(l10n.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: TextButton.styleFrom(foregroundColor: AppColors.destructive),
              child: Text(l10n.delete),
            ),
          ],
        );
      },
    );
    return result ?? false;
  }
}
