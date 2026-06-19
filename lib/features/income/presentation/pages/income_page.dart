import 'package:bypayed/core/constants/app_routes.dart';
import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_radius.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/core/theme/app_text_styles.dart';
import 'package:bypayed/features/income/presentation/cubit/income_cubit.dart';
import 'package:bypayed/features/income/presentation/cubit/income_state.dart';
import 'package:bypayed/features/income/presentation/widgets/income_source_card.dart';
import 'package:bypayed/features/income/presentation/widgets/income_timeline_widget.dart';
import 'package:bypayed/features/income/presentation/widgets/net_income_summary.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class IncomePage extends StatelessWidget {
  const IncomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<IncomeCubit, IncomeState>(
          builder: (context, state) {
            if (state is IncomeLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is IncomeError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      color: AppColors.destructive,
                      size: 48,
                    ),
                    const SizedBox(height: AppSpacing.space4),
                    Text(
                      'حدث خطأ في تحميل البيانات',
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.destructive,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.space4),
                    ElevatedButton(
                      onPressed: () {
                        context.read<IncomeCubit>().loadIncome();
                      },
                      child: const Text('إعادة المحاولة'),
                    ),
                  ],
                ),
              );
            }

            if (state is IncomeLoaded) {
              if (state.sources.isEmpty) {
                return _EmptyIncomeView(
                  onAdd: () => context.push(AppRoutes.addIncome),
                );
              }

              return CustomScrollView(
                slivers: [
                  // Header
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.screenHorizontal,
                        AppSpacing.space4,
                        AppSpacing.screenHorizontal,
                        AppSpacing.space6,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'الدخل',
                            style: AppTextStyles.display.copyWith(
                              color: AppColors.foreground,
                            ),
                          ),
                          IconButton(
                            onPressed: () =>
                                context.push(AppRoutes.addIncome),
                            icon: Container(
                              padding:
                                  const EdgeInsets.all(AppSpacing.space2),
                              decoration: BoxDecoration(
                                color: AppColors.primary10,
                                borderRadius:
                                    BorderRadius.circular(AppRadius.md),
                              ),
                              child: Icon(
                                Icons.add_rounded,
                                color: AppColors.primary,
                                size: 20,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Net Income Summary Card
                  SliverToBoxAdapter(
                    child: NetIncomeSummary(summary: state.summary),
                  ),
                  const SliverToBoxAdapter(
                    child: SizedBox(height: AppSpacing.space6),
                  ),

                  // Income Timeline
                  SliverToBoxAdapter(
                    child: IncomeTimelineWidget(sources: state.sources),
                  ),
                  const SliverToBoxAdapter(
                    child: SizedBox(height: AppSpacing.space6),
                  ),

                  // Section Header - Sources
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.screenHorizontal,
                      ),
                      child: Text(
                        'مصادر الدخل',
                        style: AppTextStyles.headline.copyWith(
                          color: AppColors.foreground,
                        ),
                      ),
                    ),
                  ),
                  const SliverToBoxAdapter(
                    child: SizedBox(height: AppSpacing.space3),
                  ),

                  // Source Cards
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.screenHorizontal,
                    ),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final source = state.sources[index];
                          return IncomeSourceCard(
                            source: source,
                            onDelete: () {
                              _showDeleteDialog(context, source.id);
                            },
                          );
                        },
                        childCount: state.sources.length,
                      ),
                    ),
                  ),

                  // Bottom padding
                  const SliverToBoxAdapter(
                    child: SizedBox(height: AppSpacing.bottomSafeArea),
                  ),
                ],
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, int id) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('حذف مصدر الدخل'),
        content: const Text('هل أنت متأكد من حذف هذا المصدر؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () {
              context.read<IncomeCubit>().deleteIncomeSource(id);
              Navigator.pop(ctx);
            },
            child: Text(
              'حذف',
              style: TextStyle(color: AppColors.destructive),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyIncomeView extends StatelessWidget {
  final VoidCallback onAdd;

  const _EmptyIncomeView({required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.space8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.space6),
              decoration: BoxDecoration(
                color: AppColors.primary10,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.account_balance_wallet_outlined,
                size: 48,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: AppSpacing.space6),
            Text(
              'لا توجد مصادر دخل بعد',
              style: AppTextStyles.headline.copyWith(
                color: AppColors.foreground,
              ),
            ),
            const SizedBox(height: AppSpacing.space2),
            Text(
              'أضف راتبك ومصادر دخلك الأخرى لبدء\nإدارة أموالك بذكاء',
              textAlign: TextAlign.center,
              style: AppTextStyles.body.copyWith(
                color: AppColors.mutedForeground,
              ),
            ),
            const SizedBox(height: AppSpacing.space8),
            ElevatedButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add_rounded),
              label: const Text('إضافة مصدر دخل'),
            ),
          ],
        ),
      ),
    );
  }
}
