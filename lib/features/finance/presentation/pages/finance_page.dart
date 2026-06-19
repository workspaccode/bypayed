import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_radius.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/core/theme/app_text_styles.dart';
import 'package:bypayed/features/budget/presentation/pages/budget_page.dart';
import 'package:bypayed/features/debts/presentation/pages/debts_page.dart';
import 'package:bypayed/features/income/presentation/pages/income_page.dart';
import 'package:flutter/material.dart';

/// Finance tab — combines Income, Debts, and Budget in inner tabs.
/// Debts and Budget tabs will be implemented in Phases 2 and 3.
class FinancePage extends StatefulWidget {
  const FinancePage({super.key});

  @override
  State<FinancePage> createState() => _FinancePageState();
}

class _FinancePageState extends State<FinancePage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenHorizontal,
                AppSpacing.space4,
                AppSpacing.screenHorizontal,
                0,
              ),
              child: Row(
                children: [
                  Text(
                    'المالية',
                    style: AppTextStyles.display.copyWith(
                      color: AppColors.foreground,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.space4),

            // Tab bar
            Container(
              margin: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenHorizontal,
              ),
              decoration: BoxDecoration(
                color: AppColors.muted,
                borderRadius: BorderRadius.circular(AppRadius.xl),
              ),
              child: TabBar(
                controller: _tabController,
                indicator: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(AppRadius.xl),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.border.withValues(alpha: 0.3),
                      blurRadius: 4,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerHeight: 0,
                labelColor: AppColors.primary,
                unselectedLabelColor: AppColors.mutedForeground,
                labelStyle: AppTextStyles.body.copyWith(
                  fontWeight: FontWeight.w700,
                ),
                unselectedLabelStyle: AppTextStyles.body,
                tabs: const [
                  Tab(text: '💰 الدخل'),
                  Tab(text: '📋 الأقساط'),
                  Tab(text: '🚦 الميزانية'),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.space2),

            // Tab views
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  const IncomePage(),
                  const DebtsPage(),
                  const BudgetPage(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
