import 'package:bypayed/core/constants/app_routes.dart';
import 'package:bypayed/core/di/injection_container.dart';
import 'package:bypayed/features/expenses/presentation/cubit/transaction_cubit.dart';
import 'package:bypayed/features/expenses/presentation/pages/add_transaction_page.dart';
import 'package:bypayed/features/debts/presentation/cubit/debts_cubit.dart';
import 'package:bypayed/features/debts/presentation/pages/add_debt_page.dart';
import 'package:bypayed/features/debts/presentation/pages/debt_detail_page.dart';
import 'package:bypayed/features/budget/domain/entities/budget_entity.dart';
import 'package:bypayed/features/budget/presentation/cubit/budget_cubit.dart';
import 'package:bypayed/features/budget/presentation/pages/set_budget_page.dart';
import 'package:bypayed/features/goals/presentation/cubit/goals_cubit.dart';
import 'package:bypayed/features/goals/presentation/pages/add_goal_page.dart';
import 'package:bypayed/features/goals/presentation/pages/goal_detail_page.dart';
import 'package:bypayed/features/income/presentation/cubit/income_cubit.dart';
import 'package:bypayed/features/income/presentation/pages/add_income_source_page.dart';
import 'package:bypayed/features/main_layout/presentation/pages/main_layout_page.dart';
import 'package:bypayed/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:bypayed/features/splash/presentation/pages/splash_page.dart';
import 'package:bypayed/features/supplies/presentation/cubit/supplies_cubit.dart';
import 'package:bypayed/features/supplies/presentation/pages/add_supply_page.dart';
import 'package:bypayed/features/salary_ritual/presentation/cubit/salary_ritual_cubit.dart';
import 'package:bypayed/features/salary_ritual/presentation/pages/salary_ritual_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  initialLocation: AppRoutes.splash,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => const SplashPage(),
    ),
    GoRoute(
      path: AppRoutes.onboarding,
      builder: (context, state) => const OnboardingPage(),
    ),
    GoRoute(
      path: AppRoutes.main,
      builder: (context, state) => const MainLayoutPage(),
    ),
    GoRoute(
      path: AppRoutes.addTransaction,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        final isExpense = extra?['isExpense'] as bool? ?? true;
        return BlocProvider.value(
          value: sl<TransactionCubit>(),
          child: AddTransactionPage(initialIsExpense: isExpense),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.addIncome,
      builder: (context, state) {
        return BlocProvider.value(
          value: sl<IncomeCubit>(),
          child: const AddIncomeSourcePage(),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.addDebt,
      builder: (context, state) {
        return BlocProvider.value(
          value: sl<DebtsCubit>(),
          child: const AddDebtPage(),
        );
      },
    ),
    GoRoute(
      path: '${AppRoutes.debtDetail}/:id',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return BlocProvider.value(
          value: sl<DebtsCubit>(),
          child: DebtDetailPage(debtId: id),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.setBudget,
      builder: (context, state) {
        final budget = state.extra as BudgetEntity?;
        return BlocProvider.value(
          value: sl<BudgetCubit>(),
          child: SetBudgetPage(existingBudget: budget),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.addGoal,
      builder: (context, state) {
        return BlocProvider.value(
          value: sl<GoalsCubit>(),
          child: const AddGoalPage(),
        );
      },
    ),
    GoRoute(
      path: '${AppRoutes.goalDetail}/:id',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return BlocProvider.value(
          value: sl<GoalsCubit>(),
          child: GoalDetailPage(goalId: id),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.addSupply,
      builder: (context, state) {
        return MultiBlocProvider(
          providers: [
            BlocProvider.value(value: sl<SuppliesCubit>()),
            BlocProvider.value(value: sl<GoalsCubit>()),
          ],
          child: const AddSupplyPage(),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.salaryRitual,
      builder: (context, state) {
        return BlocProvider.value(
          value: sl<SalaryRitualCubit>(),
          child: const SalaryRitualPage(),
        );
      },
    ),
  ],
);
