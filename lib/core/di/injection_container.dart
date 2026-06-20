import 'package:bypayed/core/database/app_database.dart';
import 'package:bypayed/core/services/date_helper_service.dart';
import 'package:bypayed/core/services/notification_service.dart';
import 'package:bypayed/core/services/salary_calculator_service.dart';
import 'package:bypayed/features/analytics/data/datasources/local/analytics_local_datasource.dart';
import 'package:bypayed/features/analytics/data/datasources/local/analytics_local_datasource_impl.dart';
import 'package:bypayed/features/analytics/data/repositories/analytics_repository_impl.dart';
import 'package:bypayed/features/analytics/domain/repositories/analytics_repository.dart';
import 'package:bypayed/features/analytics/presentation/cubit/analytics_cubit.dart';
import 'package:bypayed/features/expenses/data/datasources/local/transaction_local_datasource.dart';
import 'package:bypayed/features/expenses/data/datasources/local/transaction_local_datasource_imp.dart';
import 'package:bypayed/features/expenses/data/repositories/transaction_repository_imp.dart';
import 'package:bypayed/features/expenses/domain/repositories/transaction_repository.dart';
import 'package:bypayed/features/expenses/presentation/cubit/transaction_cubit.dart';
import 'package:bypayed/features/debts/data/datasources/local/debt_local_datasource.dart';
import 'package:bypayed/features/debts/data/datasources/local/debt_local_datasource_impl.dart';
import 'package:bypayed/features/debts/data/repositories/debt_repository_impl.dart';
import 'package:bypayed/features/debts/domain/repositories/debt_repository.dart';
import 'package:bypayed/features/debts/presentation/cubit/debts_cubit.dart';
import 'package:bypayed/features/budget/data/datasources/local/budget_local_datasource.dart';
import 'package:bypayed/features/budget/data/datasources/local/budget_local_datasource_impl.dart';
import 'package:bypayed/features/budget/data/repositories/budget_repository_impl.dart';
import 'package:bypayed/features/budget/domain/repositories/budget_repository.dart';
import 'package:bypayed/features/budget/presentation/cubit/budget_cubit.dart';
import 'package:bypayed/features/goals/data/datasources/local/goal_local_datasource.dart';
import 'package:bypayed/features/goals/data/datasources/local/goal_local_datasource_impl.dart';
import 'package:bypayed/features/goals/data/repositories/goal_repository_impl.dart';
import 'package:bypayed/features/goals/domain/repositories/goal_repository.dart';
import 'package:bypayed/features/goals/presentation/cubit/goals_cubit.dart';
import 'package:bypayed/features/supplies/data/datasources/local/supply_local_datasource.dart';
import 'package:bypayed/features/supplies/data/datasources/local/supply_local_datasource_impl.dart';
import 'package:bypayed/features/supplies/data/repositories/supply_repository_impl.dart';
import 'package:bypayed/features/supplies/domain/repositories/supply_repository.dart';
import 'package:bypayed/features/supplies/presentation/cubit/supplies_cubit.dart';
import 'package:bypayed/features/salary_ritual/domain/services/salary_distribution_service.dart';
import 'package:bypayed/features/salary_ritual/presentation/cubit/salary_ritual_cubit.dart';
import 'package:bypayed/features/income/data/datasources/local/income_local_datasource.dart';
import 'package:bypayed/features/income/data/datasources/local/income_local_datasource_impl.dart';
import 'package:bypayed/features/income/data/repositories/income_repository_impl.dart';
import 'package:bypayed/features/income/domain/repositories/income_repository.dart';
import 'package:bypayed/features/income/presentation/cubit/income_cubit.dart';
import 'package:bypayed/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:bypayed/core/theme/theme_controller.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // ── Core Services ──
  sl.registerLazySingleton(() => NotificationService());
  sl.registerLazySingleton(() => SalaryCalculatorService());
  sl.registerLazySingleton(() => DateHelperService());

  // ── Database ──
  sl.registerLazySingleton(() => AppDatabase());

  // ── SharedPreferences ──
  final prefs = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => prefs);

  // ── ThemeController ──
  sl.registerSingleton<ThemeController>(
    ThemeController(sl<SharedPreferences>()),
  );

  // ── Initialize Notifications ──
  await sl<NotificationService>().initialize();

  // ════════════════════════════════════════════
  // ── Transactions (existing) ──
  // ════════════════════════════════════════════

  // DataSource
  sl.registerLazySingleton<TransactionLocalDataSource>(
    () => TransactionLocalDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<AnalyticsLocalDataSource>(
    () => AnalyticsLocalDataSourceImpl(sl()),
  );

  // Repository
  sl.registerLazySingleton<TransactionRepository>(
    () => TransactionRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<AnalyticsRepository>(
    () => AnalyticsRepositoryImpl(sl()),
  );

  // Cubit
  sl.registerLazySingleton(() => TransactionCubit(sl()));
  sl.registerLazySingleton(() => AnalyticsCubit(sl<AnalyticsRepository>()));
  sl.registerLazySingleton(
    () => ProfileCubit(sl<TransactionRepository>(), sl<SharedPreferences>()),
  );

  // ════════════════════════════════════════════
  // ── Income ──
  // ════════════════════════════════════════════

  // DataSource
  sl.registerLazySingleton<IncomeLocalDataSource>(
    () => IncomeLocalDataSourceImpl(sl()),
  );

  // Repository
  sl.registerLazySingleton<IncomeRepository>(
    () => IncomeRepositoryImpl(sl()),
  );

  // Cubit
  sl.registerLazySingleton(
    () => IncomeCubit(sl<IncomeRepository>(), sl<NotificationService>()),
  );

  // ════════════════════════════════════════════
  // ── Debts ──
  // ════════════════════════════════════════════

  // DataSource
  sl.registerLazySingleton<DebtLocalDatasource>(
    () => DebtLocalDatasourceImpl(sl()),
  );

  // Repository
  sl.registerLazySingleton<DebtRepository>(
    () => DebtRepositoryImpl(sl()),
  );

  // Cubit
  sl.registerLazySingleton(
    () => DebtsCubit(sl<DebtRepository>(), sl<NotificationService>()),
  );

  // ════════════════════════════════════════════
  // ── Budget ──
  // ════════════════════════════════════════════

  // DataSource
  sl.registerLazySingleton<BudgetLocalDatasource>(
    () => BudgetLocalDatasourceImpl(sl()),
  );

  // Repository
  sl.registerLazySingleton<BudgetRepository>(
    () => BudgetRepositoryImpl(sl()),
  );

  // Cubit
  sl.registerLazySingleton(
    () => BudgetCubit(sl<BudgetRepository>(), sl<NotificationService>()),
  );

  // ════════════════════════════════════════════
  // ── Goals ──
  // ════════════════════════════════════════════

  // DataSource
  sl.registerLazySingleton<GoalLocalDatasource>(
    () => GoalLocalDatasourceImpl(sl()),
  );

  // Repository
  sl.registerLazySingleton<GoalRepository>(
    () => GoalRepositoryImpl(sl()),
  );

  // Cubit
  sl.registerLazySingleton(
    () => GoalsCubit(
      sl<GoalRepository>(),
      sl<IncomeRepository>(),
      sl<DebtRepository>(),
    ),
  );

  // ════════════════════════════════════════════
  // ── Supplies ──
  // ════════════════════════════════════════════

  // DataSource
  sl.registerLazySingleton<SupplyLocalDatasource>(
    () => SupplyLocalDatasourceImpl(sl()),
  );

  // Repository
  sl.registerLazySingleton<SupplyRepository>(
    () => SupplyRepositoryImpl(sl(), sl()),
  );

  // Cubit
  sl.registerLazySingleton(() => SuppliesCubit(sl()));

  // ════════════════════════════════════════════
  // ── Salary Day Ritual ──
  // ════════════════════════════════════════════

  sl.registerLazySingleton(() => SalaryDistributionService());

  sl.registerLazySingleton(
    () => SalaryRitualCubit(
      sl(),
      sl(),
      sl(),
      sl(),
      sl(),
      sl(),
    ),
  );
}
