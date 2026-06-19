import 'package:bypayed/core/constants/app_routes.dart';
import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_radius.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/core/theme/app_text_styles.dart';
import 'package:bypayed/features/debts/domain/entities/debt_entity.dart';
import 'package:bypayed/features/debts/presentation/cubit/debts_cubit.dart';
import 'package:bypayed/features/debts/presentation/cubit/debts_state.dart';
import 'package:bypayed/features/debts/presentation/widgets/debt_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class DebtsPage extends StatefulWidget {
  const DebtsPage({super.key});

  @override
  State<DebtsPage> createState() => _DebtsPageState();
}

class _DebtsPageState extends State<DebtsPage> {
  int _selectedSortIndex = 0; // 0 = استحقاق (Default), 1 = كرة الثلج (Snowball), 2 = الانهيار الجليدي (Avalanche)

  @override
  void initState() {
    super.initState();
    context.read<DebtsCubit>().loadDebts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocBuilder<DebtsCubit, DebtsState>(
        builder: (context, state) {
          if (state is DebtsLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is DebtsError) {
            return Center(
              child: Text(
                state.message,
                style: AppTextStyles.body.copyWith(color: Colors.red),
              ),
            );
          }

          if (state is DebtsLoaded) {
            final activeDebts = state.activeDebts;
            if (activeDebts.isEmpty && state.allDebts.isEmpty) {
              return _buildEmptyState();
            }

            // Determine list to show based on selected sort
            List<DebtEntity> displayedDebts;
            if (_selectedSortIndex == 1) {
              displayedDebts = state.snowballDebts;
            } else if (_selectedSortIndex == 2) {
              displayedDebts = state.avalancheDebts;
            } else {
              displayedDebts = activeDebts;
            }

            return RefreshIndicator(
              onRefresh: () => context.read<DebtsCubit>().loadDebts(),
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenHorizontal,
                  vertical: AppSpacing.space4,
                ),
                children: [
                  // Debts Summary Widget
                  _buildSummaryHeader(state),
                  const SizedBox(height: AppSpacing.space6),

                  // Sort selector
                  _buildSortSelector(),
                  const SizedBox(height: AppSpacing.space4),

                  // Debt list title
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'الالتزامات الحالية',
                        style: AppTextStyles.headline.copyWith(
                          color: AppColors.foreground,
                        ),
                      ),
                      Text(
                        '${activeDebts.length} أقساط نشطة',
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.mutedForeground,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.space3),

                  // Active debts list
                  ...displayedDebts.map((debt) {
                    return DebtCard(
                      debt: debt,
                      onTap: () => context.push(
                        '${AppRoutes.debtDetail}/${debt.id}',
                        extra: debt,
                      ),
                    );
                  }),

                  // Completed debts section if any
                  _buildCompletedSection(state.allDebts),
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(AppRoutes.addDebt),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add_rounded),
      ),
    );
  }

  Widget _buildSummaryHeader(DebtsLoaded state) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.space5),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary,
            AppColors.primary.withValues(alpha: 0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'إجمالي المديونية المتبقية',
            style: AppTextStyles.body.copyWith(
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
          const SizedBox(height: AppSpacing.space2),
          Text(
            '${state.totalRemainingAmount.toStringAsFixed(0)} ج.م',
            style: AppTextStyles.display.copyWith(
              fontSize: 32,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: AppSpacing.space4),
          const Divider(color: Colors.white24),
          const SizedBox(height: AppSpacing.space4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildHeaderStatCol(
                'إجمالي الأقساط',
                '${state.totalDebtAmount.toStringAsFixed(0)} ج.م',
              ),
              _buildHeaderStatCol(
                'الالتزام الشهري',
                '${state.totalMonthlyPayment.toStringAsFixed(0)} ج.م',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderStatCol(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.caption.copyWith(
            color: Colors.white.withValues(alpha: 0.7),
          ),
        ),
        const SizedBox(height: AppSpacing.space1),
        Text(
          value,
          style: AppTextStyles.headline.copyWith(
            color: Colors.white,
            fontSize: 18,
          ),
        ),
      ],
    );
  }

  Widget _buildSortSelector() {
    final sorts = ['يوم الاستحقاق', 'كرة الثلج ❄️', 'الانهيار الجليدي ⚡'];
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: AppColors.muted,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Row(
        children: List.generate(sorts.length, (index) {
          final isSelected = index == _selectedSortIndex;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedSortIndex = index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.card : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  border: isSelected
                      ? Border.all(color: AppColors.border)
                      : null,
                ),
                child: Text(
                  sorts[index],
                  style: AppTextStyles.body.copyWith(
                    color: isSelected ? AppColors.primary : AppColors.mutedForeground,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('📋', style: TextStyle(fontSize: 64)),
          const SizedBox(height: AppSpacing.space4),
          Text(
            'لا توجد ديون أو أقساط مضافة',
            style: AppTextStyles.headline.copyWith(
              color: AppColors.foreground,
            ),
          ),
          const SizedBox(height: AppSpacing.space2),
          Text(
            'أضف أول قسط/دين للبدء بالتتبع وتفعيل التذكيرات',
            textAlign: TextAlign.center,
            style: AppTextStyles.body.copyWith(
              color: AppColors.mutedForeground,
            ),
          ),
          const SizedBox(height: AppSpacing.space6),
          ElevatedButton.icon(
            onPressed: () => context.push(AppRoutes.addDebt),
            icon: const Icon(Icons.add_rounded),
            label: const Text('إضافة قسط جديد'),
          ),
        ],
      ),
    );
  }

  Widget _buildCompletedSection(List<DebtEntity> allDebts) {
    final completed = allDebts.where((d) => d.status == DebtStatus.completed).toList();
    if (completed.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppSpacing.space6),
        Text(
          'أقساط مكتملة 🎉',
          style: AppTextStyles.headline.copyWith(
            color: AppColors.foreground,
          ),
        ),
        const SizedBox(height: AppSpacing.space3),
        ...completed.map((debt) {
          return DebtCard(
            debt: debt,
            onTap: () => context.push(
              '${AppRoutes.debtDetail}/${debt.id}',
              extra: debt,
            ),
          );
        }),
      ],
    );
  }
}
