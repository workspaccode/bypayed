import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_radius.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/core/theme/app_text_styles.dart';
import 'package:bypayed/features/home/presentation/widgets/section_header.dart';
import 'package:bypayed/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:bypayed/features/profile/presentation/cubit/profile_state.dart';
import 'package:bypayed/features/profile/presentation/widgets/budget_progress_section.dart';
import 'package:bypayed/features/profile/presentation/widgets/profile_card.dart';
import 'package:bypayed/l10n/app_localizations.dart';
import 'package:bypayed/shared/widgets/action_row.dart';
import 'package:bypayed/shared/widgets/stats_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Top spacing
            SliverToBoxAdapter(child: SizedBox(height: AppSpacing.space6)),
            // Page header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenHorizontal,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                      Text(
                        AppLocalizations.of(context)!.profileTitle,
                      style: AppTextStyles.display.copyWith(
                        color: AppColors.foreground,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: AppSpacing.space6)),
            // Profile Card
            SliverToBoxAdapter(
              child: BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, state) {
                  if (state is ProfileLoading) {
                    return ProfileCard(
                      stats: [
                        StatItem(label: AppLocalizations.of(context)!.transaction, value: '...'),
                        StatItem(label: AppLocalizations.of(context)!.thisMonth, value: '...'),
                        StatItem(label: AppLocalizations.of(context)!.savingsRate, value: '...'),
                      ],
                    );
                  } else if (state is ProfileLoaded) {
                    return ProfileCard(
                      stats: [
                        StatItem(
                          label: AppLocalizations.of(context)!.transaction,
                          value: state.stats.totalTransactions.toString(),
                        ),
                        StatItem(
                          label: AppLocalizations.of(context)!.thisMonth,
                          value: state.stats.totalExpense.toStringAsFixed(0),
                        ),
                        StatItem(
                          label: AppLocalizations.of(context)!.savingsRate,
                          value:
                              '${state.stats.savingsRate.toStringAsFixed(0)}%',
                        ),
                      ],
                    );
                  } else if (state is ProfileError) {
                    return Column(
                      children: [
                        ProfileCard(
                          stats: [
                            StatItem(label: AppLocalizations.of(context)!.transaction, value: '-'),
                            StatItem(label: AppLocalizations.of(context)!.thisMonth, value: '-'),
                            StatItem(label: AppLocalizations.of(context)!.savingsRate, value: '-'),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.space4),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.screenHorizontal,
                          ),
                          child: Container(
                            padding: const EdgeInsets.all(AppSpacing.space4),
                            decoration: BoxDecoration(
                              color: AppColors.withAlpha(
                                AppColors.destructive,
                                0.1,
                              ),
                              borderRadius: BorderRadius.circular(AppRadius.md),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.error_outline,
                                  color: AppColors.destructive,
                                  size: 20,
                                ),
                                const SizedBox(width: AppSpacing.space3),
                                Expanded(
                                  child: Text(
                                    '${AppLocalizations.of(context)!.errorLoadingData}: ${state.message}',
                                    style: AppTextStyles.body.copyWith(
                                      color: AppColors.destructive,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  }
                  return ProfileCard(
                    stats: [
                      StatItem(label: AppLocalizations.of(context)!.transaction, value: '-'),
                      StatItem(label: AppLocalizations.of(context)!.thisMonth, value: '-'),
                      StatItem(label: AppLocalizations.of(context)!.savingsRate, value: '-'),
                    ],
                  );
                },
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: AppSpacing.space6)),
            // Budget Section
            SliverToBoxAdapter(
              child: BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, state) {
                  if (state is ProfileLoaded) {
                    if (state.budget > 0) {
                      final now = DateTime.now();
                      final lastDay = DateTime(now.year, now.month + 1, 0);
                      final daysLeft = lastDay.day - now.day;
                      final progress = state.monthlySpent / state.budget;

                      return BudgetProgressSection(
                        budgetLabel: AppLocalizations.of(context)!.monthlyBudget,
                        spentLabel: AppLocalizations.of(context)!.budgetSpent,
                        budgetAmount: '${state.budget.toStringAsFixed(0)} ${AppLocalizations.of(context)!.egp}',
                        spentAmount:
                            '${state.monthlySpent.toStringAsFixed(0)} ${AppLocalizations.of(context)!.egp}',
                        progress: progress.clamp(0.0, 1.0),
                        daysLeft: '$daysLeft ${AppLocalizations.of(context)!.daysRemaining}',
                      );
                    } else {
                      return Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.screenHorizontal,
                        ),
                        padding: const EdgeInsets.all(AppSpacing.space6),
                        decoration: BoxDecoration(
                          color: AppColors.card,
                          borderRadius: BorderRadius.circular(AppRadius.lg),
                          border: Border.all(
                            color: AppColors.border50,
                            width: 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppLocalizations.of(context)!.monthlyBudget,
                              style: AppTextStyles.caption.copyWith(
                                color: AppColors.mutedForeground,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.space3),
                            Text(
                              AppLocalizations.of(context)!.noBudgetSet,
                              style: AppTextStyles.bodyLarge.copyWith(
                                color: AppColors.foreground,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.space4),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () => _showBudgetDialog(context),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  foregroundColor: AppColors.primaryForeground,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      AppRadius.md,
                                    ),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: AppSpacing.space3,
                                  ),
                                ),
                                child: Text(
                                  AppLocalizations.of(context)!.setBudget,
                                  style: AppTextStyles.body.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: AppSpacing.space6)),
            // Data Section
            SliverToBoxAdapter(child: SectionHeader(title: AppLocalizations.of(context)!.accountAndData)),
            SliverToBoxAdapter(child: SizedBox(height: AppSpacing.space4)),
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenHorizontal,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.space5,
                  vertical: AppSpacing.space3,
                ),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  border: Border.all(color: AppColors.border50, width: 1),
                ),
                child: Column(
                  children: [
                    ActionRow(
                      icon: Icons.download_rounded,
                      iconBackgroundColor: AppColors.primary10,
                      iconColor: AppColors.primary,
                      label: AppLocalizations.of(context)!.exportCSV,
                      onTap: () async {
                        final cubit = context.read<ProfileCubit>();
                        final localizations = AppLocalizations.of(context)!;
                        final scaffoldMessenger = ScaffoldMessenger.of(context);
                        try {
                          await cubit.exportToCsv();
                          if (!context.mounted) return;
                          scaffoldMessenger.showSnackBar(
                            SnackBar(
                              content: Text(localizations.exportSuccess),
                              duration: const Duration(seconds: 2),
                            ),
                          );
                        } catch (e) {
                          if (!context.mounted) return;
                          scaffoldMessenger.showSnackBar(
                            SnackBar(
                              content: Text('${localizations.exportError}: $e'),
                              backgroundColor: AppColors.destructive,
                              duration: const Duration(seconds: 3),
                            ),
                          );
                        }
                      },
                    ),
                    Divider(
                      color: AppColors.border45,
                      indent: AppSpacing.space5,
                      endIndent: AppSpacing.space5,
                    ),
                    ActionRow(
                      icon: Icons.info_outline_rounded,
                      iconBackgroundColor: AppColors.primary10,
                      iconColor: AppColors.primary,
                      label: AppLocalizations.of(context)!.aboutApp,
                      onTap: () => _showAboutDialog(context),
                    ),
                  ],
                ),
              ),
            ),
            // Bottom padding
            SliverToBoxAdapter(child: SizedBox(height: AppSpacing.space8)),
          ],
        ),
      ),
    );
  }

  void _showBudgetDialog(BuildContext context) {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.card,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          title: Text(
            AppLocalizations.of(context)!.editBudget,
            style: AppTextStyles.headline.copyWith(color: AppColors.foreground),
          ),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.right,
            decoration: InputDecoration(
              hintText: AppLocalizations.of(context)!.enterMonthlyBudget,
              hintStyle: AppTextStyles.body.copyWith(
                color: AppColors.mutedForeground,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.md),
                borderSide: BorderSide(color: AppColors.border50),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.md),
                borderSide: BorderSide(color: AppColors.border50),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.md),
                borderSide: BorderSide(color: AppColors.primary),
              ),
            ),
            style: AppTextStyles.body.copyWith(color: AppColors.foreground),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(
                AppLocalizations.of(context)!.cancel,
                style: AppTextStyles.body.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                final amount = double.tryParse(controller.text) ?? 0;
                if (amount > 0) {
                  context.read<ProfileCubit>().setBudget(amount);
                  Navigator.of(dialogContext).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(AppLocalizations.of(context)!.budgetSetSuccess),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.primaryForeground,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
              ),
              child: Text(
                AppLocalizations.of(context)!.save,
                style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.card,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          title: Text(
            'Wallety',
            style: AppTextStyles.headline.copyWith(color: AppColors.foreground),
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Version 1.0 MVP',
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
                const SizedBox(height: AppSpacing.space4),
                Text(
                  'A personal expense tracking app built with:',
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.foreground,
                  ),
                ),
                const SizedBox(height: AppSpacing.space3),
                Text(
                  '• Flutter\n• Drift\n• flutter_bloc\n• GetIt\n• GoRouter\n• Clean Architecture',
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.foreground,
                  ),
                ),
                const SizedBox(height: AppSpacing.space4),
                Text(
                  'Wallety Team',
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.foreground,
                  ),
                ),
                const SizedBox(height: AppSpacing.space1),
                Text(
                  '© 2026',
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.primaryForeground,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
              ),
              child: Text(
                AppLocalizations.of(context)!.ok,
                style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        );
      },
    );
  }
}
