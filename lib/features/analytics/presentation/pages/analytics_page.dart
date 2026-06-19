import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/core/theme/app_text_styles.dart';
import 'package:bypayed/features/analytics/presentation/cubit/analytics_cubit.dart';
import 'package:bypayed/features/analytics/presentation/cubit/analytics_state.dart';
import 'package:bypayed/features/analytics/presentation/widgets/analytics_chart_card.dart';
import 'package:bypayed/features/analytics/presentation/widgets/line_chart_card.dart';
import 'package:bypayed/features/analytics/presentation/widgets/period_segmented_control.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:bypayed/l10n/app_localizations.dart';

class AnalyticsPage extends StatelessWidget {
  const AnalyticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: BlocBuilder<AnalyticsCubit, AnalyticsState>(
          builder: (context, state) {
            if (state is AnalyticsLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is AnalyticsError) {
              return Center(
                child: Text(
                  state.message,
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.destructive,
                  ),
                ),
              );
            }
            if (state is AnalyticsLoaded) {
              return _buildContent(context, state);
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, AnalyticsLoaded state) {
    final months = [
      AppLocalizations.of(context)!.january,
      AppLocalizations.of(context)!.february,
      AppLocalizations.of(context)!.march,
      AppLocalizations.of(context)!.april,
      AppLocalizations.of(context)!.may,
      AppLocalizations.of(context)!.june,
      AppLocalizations.of(context)!.july,
      AppLocalizations.of(context)!.august,
      AppLocalizations.of(context)!.september,
      AppLocalizations.of(context)!.october,
      AppLocalizations.of(context)!.november,
      AppLocalizations.of(context)!.december,
    ];

    final spots = state.periodSpending.asMap().entries.map((entry) {
      return FlSpot(entry.key.toDouble(), entry.value.amount);
    }).toList();

    final labels = state.periodSpending.map((ps) {
      final parts = ps.label.split('-');
      if (parts.length == 2) {
        final month = int.tryParse(parts[1]);
        if (month != null && month >= 1 && month <= 12) {
          return months[month - 1];
        }
      }
      return ps.label;
    }).toList();

    final totalExpense = NumberFormat(
      '#,##0',
      'ar',
    ).format(state.summaryResult.totalExpense);
    final comparisonPercentage = state.comparisonPercentage
        .abs()
        .toStringAsFixed(1);

    return CustomScrollView(
      slivers: [
        // Top breathing room
        SliverToBoxAdapter(child: SizedBox(height: AppSpacing.space6)),
        // Title
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.screenHorizontal,
              vertical: AppSpacing.space4,
            ),
            child: Text(
              AppLocalizations.of(context)!.analytics,
              style: AppTextStyles.display.copyWith(
                color: AppColors.foreground,
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.screenHorizontal,
            ),
            child: PeriodSegmentedControl(
              selectedPeriod: state.selectedPeriod,
              onChanged: (period) {
                context.read<AnalyticsCubit>().changePeriod(period);
              },
            ),
          ),
        ),
        // Line Chart Card
        SliverToBoxAdapter(
          child: LineChartCard(
            spots: spots,
            labels: labels,
            totalAmount: totalExpense,
            comparisonLabel: AppLocalizations.of(context)!.comparedToLastMonth,
            comparisonPercentage: comparisonPercentage,
            isIncrease: state.isIncrease,
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: AppSpacing.space6)),
        // Expense Breakdown Card
        SliverToBoxAdapter(
          child: AnalyticsChartCard(
            categories: state.categoryBreakdown,
            totalAmount: state.summaryResult.totalExpense,
          ),
        ),
        // Bottom padding
        SliverToBoxAdapter(child: SizedBox(height: AppSpacing.space8)),
      ],
    );
  }
}
