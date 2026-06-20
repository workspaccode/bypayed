import 'package:bypayed/core/constants/app_routes.dart';
import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_radius.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/core/theme/app_text_styles.dart';
import 'package:bypayed/features/income/domain/entities/income_source_entity.dart';
import 'package:bypayed/features/income/presentation/cubit/income_cubit.dart';
import 'package:bypayed/features/income/presentation/cubit/income_state.dart';
import 'package:bypayed/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SalaryRitualTriggerCard extends StatelessWidget {
  const SalaryRitualTriggerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<IncomeCubit, IncomeState>(
      builder: (context, state) {
        if (state is! IncomeLoaded || state.sources.isEmpty) {
          return const SizedBox.shrink(); // Hide if no income sources are registered
        }

        final salaries = state.sources.where((s) => s.type == IncomeType.salary && s.dayOfMonth != null).toList();
        if (salaries.isEmpty) {
          return const SizedBox.shrink(); // Hide if no salary incomes
        }

        final today = DateTime.now();
        IncomeSourceEntity? upcomingSalary;
        bool isClose = false;

        for (final salary in salaries) {
          final diff = (today.day - salary.dayOfMonth!).abs();
          if (diff <= 3) {
            upcomingSalary = salary;
            isClose = true;
            break;
          }
        }

        // Even if not close, let's keep the option open but with a standard prompt
        final salaryToDisplay = upcomingSalary ?? salaries.first;
        final dayOfMonth = salaryToDisplay.dayOfMonth;
        final l10n = AppLocalizations.of(context)!;

        return Container(
          margin: const EdgeInsets.symmetric(
            horizontal: AppSpacing.screenHorizontal,
          ),
          decoration: BoxDecoration(
            gradient: isClose
                ? AppColors.ctaGradientLinear
                : LinearGradient(
                    colors: [AppColors.card, AppColors.cardSecondary],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(
              color: isClose ? Colors.transparent : AppColors.border,
            ),
            boxShadow: isClose
                ? [
                    BoxShadow(
                      color: AppColors.primaryAlpha(0.2),
                      blurRadius: 15,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => context.push(AppRoutes.salaryRitual),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.space5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: isClose ? Colors.white.withValues(alpha: 0.2) : AppColors.primary10,
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  '🎯',
                                  style: TextStyle(fontSize: 16, color: isClose ? Colors.white : AppColors.primary),
                                ),
                              ),
                              const SizedBox(width: AppSpacing.space3),
                              Text(
                                l10n.salaryRitualTriggerTitle,
                                style: AppTextStyles.headline.copyWith(
                                  fontSize: 16,
                                  color: isClose ? Colors.white : AppColors.foreground,
                                ),
                              ),
                            ],
                          ),
                          Icon(
                            Icons.arrow_forward_rounded,
                            color: isClose ? Colors.white : AppColors.mutedForeground,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.space3),
                      Text(
                        isClose
                            ? l10n.salaryRitualTriggerActive
                            : l10n.salaryRitualTriggerUpcoming(dayOfMonth.toString()),
                        style: AppTextStyles.body.copyWith(
                          color: isClose ? Colors.white.withValues(alpha: 0.9) : AppColors.mutedForeground,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.space4),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: isClose ? Colors.white : AppColors.primary,
                            borderRadius: BorderRadius.circular(AppRadius.md),
                          ),
                          child: Text(
                            l10n.startDistributionButton,
                            style: AppTextStyles.body.copyWith(
                              color: isClose ? AppColors.primary : Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
