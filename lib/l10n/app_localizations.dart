import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'bypayed'**
  String get appName;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @analytics.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get analytics;

  /// No description provided for @transactions.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get transactions;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'My Account'**
  String get profileTitle;

  /// No description provided for @finance.
  ///
  /// In en, this message translates to:
  /// **'Finance'**
  String get finance;

  /// No description provided for @goals.
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get goals;

  /// No description provided for @supplies.
  ///
  /// In en, this message translates to:
  /// **'Supplies'**
  String get supplies;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingStart.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get onboardingStart;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'Track Your Expenses'**
  String get onboardingTitle1;

  /// No description provided for @onboardingDesc1.
  ///
  /// In en, this message translates to:
  /// **'Easily record your daily expenses to stay on top of your budget and decisions'**
  String get onboardingDesc1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'Analyze Smartly'**
  String get onboardingTitle2;

  /// No description provided for @onboardingDesc2.
  ///
  /// In en, this message translates to:
  /// **'See your expense distribution across categories to improve your budget'**
  String get onboardingDesc2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'Save & Invest Smartly'**
  String get onboardingTitle3;

  /// No description provided for @onboardingDesc3.
  ///
  /// In en, this message translates to:
  /// **'Set savings goals and plan your financial future with smart tips'**
  String get onboardingDesc3;

  /// No description provided for @greetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good Morning ☀️'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good Afternoon 🌤️'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good Evening 🌙'**
  String get greetingEvening;

  /// No description provided for @greetingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track your expenses and financial goals'**
  String get greetingSubtitle;

  /// No description provided for @balance.
  ///
  /// In en, this message translates to:
  /// **'Current Balance'**
  String get balance;

  /// No description provided for @income.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get income;

  /// No description provided for @expenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get expenses;

  /// No description provided for @addIncome.
  ///
  /// In en, this message translates to:
  /// **'Add Income'**
  String get addIncome;

  /// No description provided for @addExpense.
  ///
  /// In en, this message translates to:
  /// **'Add Expense'**
  String get addExpense;

  /// No description provided for @recentTransactions.
  ///
  /// In en, this message translates to:
  /// **'Recent Transactions'**
  String get recentTransactions;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// No description provided for @addFirstTransaction.
  ///
  /// In en, this message translates to:
  /// **'Add your first transaction'**
  String get addFirstTransaction;

  /// No description provided for @addTransaction.
  ///
  /// In en, this message translates to:
  /// **'Add Transaction'**
  String get addTransaction;

  /// No description provided for @expense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get expense;

  /// No description provided for @incomeLabel.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get incomeLabel;

  /// No description provided for @errorLoadingData.
  ///
  /// In en, this message translates to:
  /// **'Error loading data'**
  String get errorLoadingData;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @searchTransactions.
  ///
  /// In en, this message translates to:
  /// **'Search transactions...'**
  String get searchTransactions;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @food.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get food;

  /// No description provided for @transport.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get transport;

  /// No description provided for @bills.
  ///
  /// In en, this message translates to:
  /// **'Bills'**
  String get bills;

  /// No description provided for @shopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get shopping;

  /// No description provided for @entertainment.
  ///
  /// In en, this message translates to:
  /// **'Entertainment'**
  String get entertainment;

  /// No description provided for @salary.
  ///
  /// In en, this message translates to:
  /// **'Salary'**
  String get salary;

  /// No description provided for @health.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get health;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @enterAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter amount'**
  String get enterAmount;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @enterDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter transaction description'**
  String get enterDescription;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @saveTransaction.
  ///
  /// In en, this message translates to:
  /// **'Save Transaction'**
  String get saveTransaction;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @addExpenseTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Expense'**
  String get addExpenseTitle;

  /// No description provided for @addIncomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Income'**
  String get addIncomeTitle;

  /// No description provided for @editBudget.
  ///
  /// In en, this message translates to:
  /// **'Edit Budget'**
  String get editBudget;

  /// No description provided for @monthlyBudget.
  ///
  /// In en, this message translates to:
  /// **'Monthly Budget'**
  String get monthlyBudget;

  /// No description provided for @budgetSpent.
  ///
  /// In en, this message translates to:
  /// **'Spent from budget'**
  String get budgetSpent;

  /// No description provided for @daysRemaining.
  ///
  /// In en, this message translates to:
  /// **'Days remaining'**
  String get daysRemaining;

  /// No description provided for @noBudgetSet.
  ///
  /// In en, this message translates to:
  /// **'No budget set yet'**
  String get noBudgetSet;

  /// No description provided for @setBudget.
  ///
  /// In en, this message translates to:
  /// **'Set Budget'**
  String get setBudget;

  /// No description provided for @enterMonthlyBudget.
  ///
  /// In en, this message translates to:
  /// **'Enter monthly budget'**
  String get enterMonthlyBudget;

  /// No description provided for @budgetSetSuccess.
  ///
  /// In en, this message translates to:
  /// **'Budget set successfully'**
  String get budgetSetSuccess;

  /// No description provided for @transactionAddedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Transaction added successfully'**
  String get transactionAddedSuccess;

  /// No description provided for @transactionDeleted.
  ///
  /// In en, this message translates to:
  /// **'Transaction deleted'**
  String get transactionDeleted;

  /// No description provided for @exportCSV.
  ///
  /// In en, this message translates to:
  /// **'Export Data CSV'**
  String get exportCSV;

  /// No description provided for @exportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Data exported successfully'**
  String get exportSuccess;

  /// No description provided for @exportError.
  ///
  /// In en, this message translates to:
  /// **'Error exporting data'**
  String get exportError;

  /// No description provided for @aboutApp.
  ///
  /// In en, this message translates to:
  /// **'About the app'**
  String get aboutApp;

  /// No description provided for @accountAndData.
  ///
  /// In en, this message translates to:
  /// **'Account & Data'**
  String get accountAndData;

  /// No description provided for @yourStats.
  ///
  /// In en, this message translates to:
  /// **'Your Financial Stats'**
  String get yourStats;

  /// No description provided for @statsSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary of your activity within the app'**
  String get statsSummary;

  /// No description provided for @errorOccurred.
  ///
  /// In en, this message translates to:
  /// **'An error occurred'**
  String get errorOccurred;

  /// No description provided for @noTransactions.
  ///
  /// In en, this message translates to:
  /// **'No transactions'**
  String get noTransactions;

  /// No description provided for @noSearchResults.
  ///
  /// In en, this message translates to:
  /// **'No search results'**
  String get noSearchResults;

  /// No description provided for @pleaseEnterAmount.
  ///
  /// In en, this message translates to:
  /// **'Please enter an amount'**
  String get pleaseEnterAmount;

  /// No description provided for @pleaseEnterValidAmount.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid amount'**
  String get pleaseEnterValidAmount;

  /// No description provided for @pleaseSelectCategory.
  ///
  /// In en, this message translates to:
  /// **'Please select a category'**
  String get pleaseSelectCategory;

  /// No description provided for @noExpensesRecorded.
  ///
  /// In en, this message translates to:
  /// **'No expenses recorded'**
  String get noExpensesRecorded;

  /// No description provided for @totalSpending.
  ///
  /// In en, this message translates to:
  /// **'Total Spending'**
  String get totalSpending;

  /// No description provided for @spendingBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Spending Breakdown'**
  String get spendingBreakdown;

  /// No description provided for @monthlySpendingTrend.
  ///
  /// In en, this message translates to:
  /// **'Monthly Spending Trend'**
  String get monthlySpendingTrend;

  /// No description provided for @addMoreTransactions.
  ///
  /// In en, this message translates to:
  /// **'Add more transactions to see the trend'**
  String get addMoreTransactions;

  /// No description provided for @comparedToLastMonth.
  ///
  /// In en, this message translates to:
  /// **'Compared to last month'**
  String get comparedToLastMonth;

  /// No description provided for @week.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get week;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// No description provided for @threeMonths.
  ///
  /// In en, this message translates to:
  /// **'3 Months'**
  String get threeMonths;

  /// No description provided for @january.
  ///
  /// In en, this message translates to:
  /// **'January'**
  String get january;

  /// No description provided for @february.
  ///
  /// In en, this message translates to:
  /// **'February'**
  String get february;

  /// No description provided for @march.
  ///
  /// In en, this message translates to:
  /// **'March'**
  String get march;

  /// No description provided for @april.
  ///
  /// In en, this message translates to:
  /// **'April'**
  String get april;

  /// No description provided for @may.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get may;

  /// No description provided for @june.
  ///
  /// In en, this message translates to:
  /// **'June'**
  String get june;

  /// No description provided for @july.
  ///
  /// In en, this message translates to:
  /// **'July'**
  String get july;

  /// No description provided for @august.
  ///
  /// In en, this message translates to:
  /// **'August'**
  String get august;

  /// No description provided for @september.
  ///
  /// In en, this message translates to:
  /// **'September'**
  String get september;

  /// No description provided for @october.
  ///
  /// In en, this message translates to:
  /// **'October'**
  String get october;

  /// No description provided for @november.
  ///
  /// In en, this message translates to:
  /// **'November'**
  String get november;

  /// No description provided for @december.
  ///
  /// In en, this message translates to:
  /// **'December'**
  String get december;

  /// No description provided for @egp.
  ///
  /// In en, this message translates to:
  /// **'EGP'**
  String get egp;

  /// No description provided for @transaction.
  ///
  /// In en, this message translates to:
  /// **'Transaction'**
  String get transaction;

  /// No description provided for @thisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get thisMonth;

  /// No description provided for @savingsRate.
  ///
  /// In en, this message translates to:
  /// **'Savings Rate'**
  String get savingsRate;

  /// No description provided for @incomeSources.
  ///
  /// In en, this message translates to:
  /// **'Income Sources'**
  String get incomeSources;

  /// No description provided for @addIncomeSource.
  ///
  /// In en, this message translates to:
  /// **'Add Income Source'**
  String get addIncomeSource;

  /// No description provided for @netMonthlyIncome.
  ///
  /// In en, this message translates to:
  /// **'Net Monthly Income'**
  String get netMonthlyIncome;

  /// No description provided for @recurringIncome.
  ///
  /// In en, this message translates to:
  /// **'Recurring Income'**
  String get recurringIncome;

  /// No description provided for @additionalIncome.
  ///
  /// In en, this message translates to:
  /// **'Additional Income'**
  String get additionalIncome;

  /// No description provided for @deductions.
  ///
  /// In en, this message translates to:
  /// **'Deductions'**
  String get deductions;

  /// No description provided for @incomeTimeline.
  ///
  /// In en, this message translates to:
  /// **'Monthly Income Timeline'**
  String get incomeTimeline;

  /// No description provided for @noIncomeSources.
  ///
  /// In en, this message translates to:
  /// **'No income sources yet'**
  String get noIncomeSources;

  /// No description provided for @addIncomeSourceHint.
  ///
  /// In en, this message translates to:
  /// **'Add your salary and other income sources'**
  String get addIncomeSourceHint;

  /// No description provided for @deleteIncomeSource.
  ///
  /// In en, this message translates to:
  /// **'Delete Income Source'**
  String get deleteIncomeSource;

  /// No description provided for @deleteConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this source?'**
  String get deleteConfirmation;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @incomeSourceName.
  ///
  /// In en, this message translates to:
  /// **'Source Name'**
  String get incomeSourceName;

  /// No description provided for @incomeType.
  ///
  /// In en, this message translates to:
  /// **'Income Type'**
  String get incomeType;

  /// No description provided for @tag.
  ///
  /// In en, this message translates to:
  /// **'Tag'**
  String get tag;

  /// No description provided for @tagOptional.
  ///
  /// In en, this message translates to:
  /// **'Tag (optional)'**
  String get tagOptional;

  /// No description provided for @recurring.
  ///
  /// In en, this message translates to:
  /// **'Recurring Income'**
  String get recurring;

  /// No description provided for @recurringMonthly.
  ///
  /// In en, this message translates to:
  /// **'Repeats every month'**
  String get recurringMonthly;

  /// No description provided for @dayOfMonth.
  ///
  /// In en, this message translates to:
  /// **'Day of month received'**
  String get dayOfMonth;

  /// No description provided for @saveIncomeSource.
  ///
  /// In en, this message translates to:
  /// **'Save Income Source'**
  String get saveIncomeSource;

  /// No description provided for @debts.
  ///
  /// In en, this message translates to:
  /// **'Installments'**
  String get debts;

  /// No description provided for @budgetLimits.
  ///
  /// In en, this message translates to:
  /// **'Spending Limits'**
  String get budgetLimits;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming Soon'**
  String get comingSoon;

  /// No description provided for @savingGoals.
  ///
  /// In en, this message translates to:
  /// **'Saving Goals'**
  String get savingGoals;

  /// No description provided for @savingGoalsTitle.
  ///
  /// In en, this message translates to:
  /// **'Saving Goals & Plans'**
  String get savingGoalsTitle;

  /// No description provided for @goalHighlight.
  ///
  /// In en, this message translates to:
  /// **'Top Goal'**
  String get goalHighlight;

  /// No description provided for @totalProgress.
  ///
  /// In en, this message translates to:
  /// **'Overall Progress'**
  String get totalProgress;

  /// No description provided for @overallocationAlert.
  ///
  /// In en, this message translates to:
  /// **'Alert: Goal allocations exceed available income!'**
  String get overallocationAlert;

  /// No description provided for @goalsTab.
  ///
  /// In en, this message translates to:
  /// **'Buckets'**
  String get goalsTab;

  /// No description provided for @priorityTab.
  ///
  /// In en, this message translates to:
  /// **'Priority Matrix'**
  String get priorityTab;

  /// No description provided for @addGoal.
  ///
  /// In en, this message translates to:
  /// **'Add Saving Goal'**
  String get addGoal;

  /// No description provided for @editGoal.
  ///
  /// In en, this message translates to:
  /// **'Edit Saving Goal'**
  String get editGoal;

  /// No description provided for @goalType.
  ///
  /// In en, this message translates to:
  /// **'Goal Type'**
  String get goalType;

  /// No description provided for @goalName.
  ///
  /// In en, this message translates to:
  /// **'Goal Name'**
  String get goalName;

  /// No description provided for @goalNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., House deposit, Summer trip'**
  String get goalNameHint;

  /// No description provided for @targetAmount.
  ///
  /// In en, this message translates to:
  /// **'Target Amount'**
  String get targetAmount;

  /// No description provided for @monthlyAllocation.
  ///
  /// In en, this message translates to:
  /// **'Monthly Allocation'**
  String get monthlyAllocation;

  /// No description provided for @autoDeduct.
  ///
  /// In en, this message translates to:
  /// **'Auto Deduct from Salary'**
  String get autoDeduct;

  /// No description provided for @autoDeductHint.
  ///
  /// In en, this message translates to:
  /// **'Deducted automatically during salary distribution'**
  String get autoDeductHint;

  /// No description provided for @deadlineOptional.
  ///
  /// In en, this message translates to:
  /// **'Target deadline (optional)'**
  String get deadlineOptional;

  /// No description provided for @deadlineSet.
  ///
  /// In en, this message translates to:
  /// **'Deadline'**
  String get deadlineSet;

  /// No description provided for @saveGoal.
  ///
  /// In en, this message translates to:
  /// **'Save Saving Goal'**
  String get saveGoal;

  /// No description provided for @priorityLabel.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get priorityLabel;

  /// No description provided for @priorityStrength.
  ///
  /// In en, this message translates to:
  /// **'Priority Strength'**
  String get priorityStrength;

  /// No description provided for @monthsRemaining.
  ///
  /// In en, this message translates to:
  /// **'Expected duration'**
  String get monthsRemaining;

  /// No description provided for @monthsUnit.
  ///
  /// In en, this message translates to:
  /// **'months'**
  String get monthsUnit;

  /// No description provided for @noGoalsYet.
  ///
  /// In en, this message translates to:
  /// **'No saving goals yet'**
  String get noGoalsYet;

  /// No description provided for @goalsEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Set your goals (buy a car, trip, investment) to track your savings'**
  String get goalsEmptyHint;

  /// No description provided for @createGoal.
  ///
  /// In en, this message translates to:
  /// **'Create New Goal'**
  String get createGoal;

  /// No description provided for @goalDetail.
  ///
  /// In en, this message translates to:
  /// **'Goal Details'**
  String get goalDetail;

  /// No description provided for @suppliesTitle.
  ///
  /// In en, this message translates to:
  /// **'Supplies & Subscriptions'**
  String get suppliesTitle;

  /// No description provided for @personal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get personal;

  /// No description provided for @work.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get work;

  /// No description provided for @homeCategory.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeCategory;

  /// No description provided for @autoDeductFixed.
  ///
  /// In en, this message translates to:
  /// **'Total Auto-Deducted Supplies'**
  String get autoDeductFixed;

  /// No description provided for @autoDeductLabel.
  ///
  /// In en, this message translates to:
  /// **'Auto Deduct'**
  String get autoDeductLabel;

  /// No description provided for @autoDeductSupplyHint.
  ///
  /// In en, this message translates to:
  /// **'Deducted as a main expense in Salary Day'**
  String get autoDeductSupplyHint;

  /// No description provided for @linkedGoal.
  ///
  /// In en, this message translates to:
  /// **'Linked to'**
  String get linkedGoal;

  /// No description provided for @nextRenewal.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextRenewal;

  /// No description provided for @payOrRenew.
  ///
  /// In en, this message translates to:
  /// **'Pay / Renew'**
  String get payOrRenew;

  /// No description provided for @noSupplies.
  ///
  /// In en, this message translates to:
  /// **'No supplies in this category'**
  String get noSupplies;

  /// No description provided for @deleteSupply.
  ///
  /// In en, this message translates to:
  /// **'Delete Supply'**
  String get deleteSupply;

  /// No description provided for @deleteSupplyConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this supply? This will cancel its reminders.'**
  String get deleteSupplyConfirm;

  /// No description provided for @addSupply.
  ///
  /// In en, this message translates to:
  /// **'Add New Supply'**
  String get addSupply;

  /// No description provided for @supplyName.
  ///
  /// In en, this message translates to:
  /// **'Supply or Subscription Name'**
  String get supplyName;

  /// No description provided for @supplyNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Netflix subscription, electricity bill'**
  String get supplyNameHint;

  /// No description provided for @costLabel.
  ///
  /// In en, this message translates to:
  /// **'Cost / Value'**
  String get costLabel;

  /// No description provided for @recurrenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Recurrence'**
  String get recurrenceLabel;

  /// No description provided for @monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthly;

  /// No description provided for @quarterly.
  ///
  /// In en, this message translates to:
  /// **'Quarterly'**
  String get quarterly;

  /// No description provided for @yearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get yearly;

  /// No description provided for @oneTime.
  ///
  /// In en, this message translates to:
  /// **'One-time'**
  String get oneTime;

  /// No description provided for @nextDueDate.
  ///
  /// In en, this message translates to:
  /// **'Next Renewal or Due Date'**
  String get nextDueDate;

  /// No description provided for @linkGoalOptional.
  ///
  /// In en, this message translates to:
  /// **'Link to a savings goal (optional)'**
  String get linkGoalOptional;

  /// No description provided for @noLink.
  ///
  /// In en, this message translates to:
  /// **'No Link'**
  String get noLink;

  /// No description provided for @notesOptional.
  ///
  /// In en, this message translates to:
  /// **'Additional notes'**
  String get notesOptional;

  /// No description provided for @notesHint.
  ///
  /// In en, this message translates to:
  /// **'Payment details, subscription numbers...'**
  String get notesHint;

  /// No description provided for @saveSupply.
  ///
  /// In en, this message translates to:
  /// **'Save Supply'**
  String get saveSupply;

  /// No description provided for @markPaidSuccess.
  ///
  /// In en, this message translates to:
  /// **'Supply renewal recorded successfully!'**
  String get markPaidSuccess;

  /// No description provided for @salaryRitual.
  ///
  /// In en, this message translates to:
  /// **'Salary Day Ritual 🎯'**
  String get salaryRitual;

  /// No description provided for @salaryRitualHeader.
  ///
  /// In en, this message translates to:
  /// **'Monthly Salary Day Ritual'**
  String get salaryRitualHeader;

  /// No description provided for @salaryRitualSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm the distribution items to automatically update buckets and supplies.'**
  String get salaryRitualSubtitle;

  /// No description provided for @salaryRitualIntro.
  ///
  /// In en, this message translates to:
  /// **'Salary Monthly Organization'**
  String get salaryRitualIntro;

  /// No description provided for @stepTotalIncome.
  ///
  /// In en, this message translates to:
  /// **'Total Monthly Income'**
  String get stepTotalIncome;

  /// No description provided for @stepTotalIncomeDesc.
  ///
  /// In en, this message translates to:
  /// **'Total of all active income sources and salaries.'**
  String get stepTotalIncomeDesc;

  /// No description provided for @stepDebts.
  ///
  /// In en, this message translates to:
  /// **'Mandatory Installments & Debts'**
  String get stepDebts;

  /// No description provided for @noDebts.
  ///
  /// In en, this message translates to:
  /// **'No active installments currently.'**
  String get noDebts;

  /// No description provided for @stepSupplies.
  ///
  /// In en, this message translates to:
  /// **'Fixed Supplies & Subscriptions'**
  String get stepSupplies;

  /// No description provided for @noSuppliesAuto.
  ///
  /// In en, this message translates to:
  /// **'No automatically deducted subscriptions.'**
  String get noSuppliesAuto;

  /// No description provided for @stepGoals.
  ///
  /// In en, this message translates to:
  /// **'Goal Allocations & Savings'**
  String get stepGoals;

  /// No description provided for @noGoalsAuto.
  ///
  /// In en, this message translates to:
  /// **'No active goals for auto deduction.'**
  String get noGoalsAuto;

  /// No description provided for @stepExtraSavings.
  ///
  /// In en, this message translates to:
  /// **'Extra Savings Boost (optional)'**
  String get stepExtraSavings;

  /// No description provided for @stepExtraSavingsDesc.
  ///
  /// In en, this message translates to:
  /// **'If you have extra surplus this month and want to save it, add it here to avoid spending it.'**
  String get stepExtraSavingsDesc;

  /// No description provided for @extraSavingsLabel.
  ///
  /// In en, this message translates to:
  /// **'Extra Savings Amount'**
  String get extraSavingsLabel;

  /// No description provided for @freeBalanceRemaining.
  ///
  /// In en, this message translates to:
  /// **'Free Remaining Budget'**
  String get freeBalanceRemaining;

  /// No description provided for @suggestedDailyBudget.
  ///
  /// In en, this message translates to:
  /// **'Suggested Daily Budget'**
  String get suggestedDailyBudget;

  /// No description provided for @confirmSalaryDistribution.
  ///
  /// In en, this message translates to:
  /// **'Confirm & Apply Salary Distribution 🚀'**
  String get confirmSalaryDistribution;

  /// No description provided for @ritualSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'🎉 Distributed Successfully!'**
  String get ritualSuccessTitle;

  /// No description provided for @ritualSuccessDesc.
  ///
  /// In en, this message translates to:
  /// **'You have completed the salary day ritual successfully! Goal allocations distributed and automatic subscriptions marked as paid.'**
  String get ritualSuccessDesc;

  /// No description provided for @suggestedDailyBudgetLabel.
  ///
  /// In en, this message translates to:
  /// **'Suggested Daily Budget:'**
  String get suggestedDailyBudgetLabel;

  /// No description provided for @backToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get backToHome;

  /// No description provided for @salaryRitualTriggerTitle.
  ///
  /// In en, this message translates to:
  /// **'Monthly Salary Day Ritual'**
  String get salaryRitualTriggerTitle;

  /// No description provided for @salaryRitualTriggerActive.
  ///
  /// In en, this message translates to:
  /// **'Salary Day is here! Did you receive your payout? Start distributing it to cover your installments and subscriptions automatically.'**
  String get salaryRitualTriggerActive;

  /// No description provided for @salaryRitualTriggerUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Next salary payout is due on day {day} of the month. You can enter now to try the distribution ritual.'**
  String salaryRitualTriggerUpcoming(Object day);

  /// No description provided for @startDistributionButton.
  ///
  /// In en, this message translates to:
  /// **'Start Distribution Now 🚀'**
  String get startDistributionButton;

  /// No description provided for @goalTypeRent.
  ///
  /// In en, this message translates to:
  /// **'Rent'**
  String get goalTypeRent;

  /// No description provided for @goalTypeTravel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get goalTypeTravel;

  /// No description provided for @goalTypeTech.
  ///
  /// In en, this message translates to:
  /// **'Tech'**
  String get goalTypeTech;

  /// No description provided for @goalTypeEmergency.
  ///
  /// In en, this message translates to:
  /// **'Emergency'**
  String get goalTypeEmergency;

  /// No description provided for @goalTypeFamily.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get goalTypeFamily;

  /// No description provided for @goalTypeCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get goalTypeCustom;

  /// No description provided for @goalStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get goalStatusActive;

  /// No description provided for @goalStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get goalStatusCompleted;

  /// No description provided for @goalStatusPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get goalStatusPaused;

  /// No description provided for @pleaseEnterSupplyName.
  ///
  /// In en, this message translates to:
  /// **'Please enter supply name'**
  String get pleaseEnterSupplyName;

  /// No description provided for @pleaseEnterCost.
  ///
  /// In en, this message translates to:
  /// **'Please enter cost'**
  String get pleaseEnterCost;

  /// No description provided for @renewalDateSelected.
  ///
  /// In en, this message translates to:
  /// **'Renewal date: {date}'**
  String renewalDateSelected(Object date);

  /// No description provided for @noIncomeDetailsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No salary details are available. Please make sure you have added income sources first!'**
  String get noIncomeDetailsAvailable;

  /// No description provided for @dailyBudgetUnit.
  ///
  /// In en, this message translates to:
  /// **'{amount} {egp} / daily'**
  String dailyBudgetUnit(Object amount, Object egp);

  /// No description provided for @goalAllocationExceedsIncome.
  ///
  /// In en, this message translates to:
  /// **'Alert: Goal allocations exceed available income by {excess} {egp}. Please adjust them to avoid a deficit.'**
  String goalAllocationExceedsIncome(Object egp, Object excess);

  /// No description provided for @allocatedSavingsGoals.
  ///
  /// In en, this message translates to:
  /// **'Allocated Savings for Goals'**
  String get allocatedSavingsGoals;

  /// No description provided for @availableForGoalsLabel.
  ///
  /// In en, this message translates to:
  /// **'Available for Goals: {amount} {egp}'**
  String availableForGoalsLabel(Object amount, Object egp);

  /// No description provided for @percentageOfAvailableSurplus.
  ///
  /// In en, this message translates to:
  /// **'{percentage}% of available surplus'**
  String percentageOfAvailableSurplus(Object percentage);

  /// No description provided for @noActiveGoalsToRank.
  ///
  /// In en, this message translates to:
  /// **'No active goals to prioritize'**
  String get noActiveGoalsToRank;

  /// No description provided for @dragGoalsToReorder.
  ///
  /// In en, this message translates to:
  /// **'Drag goals to reorder priorities (1 = Highest priority):'**
  String get dragGoalsToReorder;

  /// No description provided for @priorityStrengthScore.
  ///
  /// In en, this message translates to:
  /// **'Priority Strength: {score} / 100'**
  String priorityStrengthScore(Object score);

  /// No description provided for @priorityRank.
  ///
  /// In en, this message translates to:
  /// **'Priority {rank}'**
  String priorityRank(Object rank);

  /// No description provided for @pleaseEnterGoalName.
  ///
  /// In en, this message translates to:
  /// **'Please enter goal name'**
  String get pleaseEnterGoalName;

  /// No description provided for @pleaseEnterTargetAmount.
  ///
  /// In en, this message translates to:
  /// **'Please enter target amount'**
  String get pleaseEnterTargetAmount;

  /// No description provided for @egpMonthly.
  ///
  /// In en, this message translates to:
  /// **'EGP/month'**
  String get egpMonthly;

  /// No description provided for @pleaseEnterMonthlyAllocation.
  ///
  /// In en, this message translates to:
  /// **'Please enter monthly allocation'**
  String get pleaseEnterMonthlyAllocation;

  /// No description provided for @goalIcon.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get goalIcon;

  /// No description provided for @goalColor.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get goalColor;

  /// No description provided for @thisColor.
  ///
  /// In en, this message translates to:
  /// **'This color'**
  String get thisColor;

  /// No description provided for @deadlineSelected.
  ///
  /// In en, this message translates to:
  /// **'Deadline: {date}'**
  String deadlineSelected(Object date);

  /// No description provided for @goalNotFound.
  ///
  /// In en, this message translates to:
  /// **'Goal not found'**
  String get goalNotFound;

  /// No description provided for @amountSavedSoFar.
  ///
  /// In en, this message translates to:
  /// **'Amount Saved So Far'**
  String get amountSavedSoFar;

  /// No description provided for @outOfTotalTarget.
  ///
  /// In en, this message translates to:
  /// **'Out of total target: {target} {egp}'**
  String outOfTotalTarget(Object egp, Object target);

  /// No description provided for @egpPerMonth.
  ///
  /// In en, this message translates to:
  /// **'EGP/month'**
  String get egpPerMonth;

  /// No description provided for @remainingToGoal.
  ///
  /// In en, this message translates to:
  /// **'Remaining to Goal'**
  String get remainingToGoal;

  /// No description provided for @deductionMethod.
  ///
  /// In en, this message translates to:
  /// **'Deduction Method'**
  String get deductionMethod;

  /// No description provided for @autoDeductAtSalary.
  ///
  /// In en, this message translates to:
  /// **'Auto-deducted at salary payout'**
  String get autoDeductAtSalary;

  /// No description provided for @manualContribution.
  ///
  /// In en, this message translates to:
  /// **'Manual contribution'**
  String get manualContribution;

  /// No description provided for @monthsRemainingVal.
  ///
  /// In en, this message translates to:
  /// **'{months} months'**
  String monthsRemainingVal(Object months);

  /// No description provided for @finalTargetDeadline.
  ///
  /// In en, this message translates to:
  /// **'Final Target Deadline'**
  String get finalTargetDeadline;

  /// No description provided for @currentGoalPriority.
  ///
  /// In en, this message translates to:
  /// **'Current Goal Priority'**
  String get currentGoalPriority;

  /// No description provided for @priorityVal.
  ///
  /// In en, this message translates to:
  /// **'Priority {priority}'**
  String priorityVal(Object priority);

  /// No description provided for @addManualContribution.
  ///
  /// In en, this message translates to:
  /// **'Add Manual Contribution'**
  String get addManualContribution;

  /// No description provided for @contributionHistory.
  ///
  /// In en, this message translates to:
  /// **'Contribution & Savings History'**
  String get contributionHistory;

  /// No description provided for @noContributionsYet.
  ///
  /// In en, this message translates to:
  /// **'No contributions deposited yet'**
  String get noContributionsYet;

  /// No description provided for @sourceSalaryAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto salary deduction'**
  String get sourceSalaryAuto;

  /// No description provided for @sourceRollover.
  ///
  /// In en, this message translates to:
  /// **'Budget surplus rollover'**
  String get sourceRollover;

  /// No description provided for @sourceManual.
  ///
  /// In en, this message translates to:
  /// **'Manual contribution'**
  String get sourceManual;

  /// No description provided for @manualContributionTitle.
  ///
  /// In en, this message translates to:
  /// **'Manual Contribution'**
  String get manualContributionTitle;

  /// No description provided for @amountToSave.
  ///
  /// In en, this message translates to:
  /// **'Amount to Save'**
  String get amountToSave;

  /// No description provided for @amountExceedsRemaining.
  ///
  /// In en, this message translates to:
  /// **'Amount exceeds remaining target'**
  String get amountExceedsRemaining;

  /// No description provided for @depositSavings.
  ///
  /// In en, this message translates to:
  /// **'Deposit Savings'**
  String get depositSavings;

  /// No description provided for @contributionSuccess.
  ///
  /// In en, this message translates to:
  /// **'Contribution deposited successfully 🎉'**
  String get contributionSuccess;

  /// No description provided for @accelerateGoal.
  ///
  /// In en, this message translates to:
  /// **'Accelerate Goal ⚡'**
  String get accelerateGoal;

  /// No description provided for @accelerateGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Accelerate Saving Goal ⚡'**
  String get accelerateGoalTitle;

  /// No description provided for @accelerateGoalDesc.
  ///
  /// In en, this message translates to:
  /// **'When accelerating this goal, the system will deduct the required amount from lower-priority goal allocations (up to 20% per goal) and transfer them to this goal to reach it faster.'**
  String get accelerateGoalDesc;

  /// No description provided for @requiredMonthlyIncrease.
  ///
  /// In en, this message translates to:
  /// **'Required Monthly Increase Amount'**
  String get requiredMonthlyIncrease;

  /// No description provided for @pleaseEnterIncreaseAmount.
  ///
  /// In en, this message translates to:
  /// **'Please enter increase amount'**
  String get pleaseEnterIncreaseAmount;

  /// No description provided for @activateAcceleration.
  ///
  /// In en, this message translates to:
  /// **'Activate Acceleration'**
  String get activateAcceleration;

  /// No description provided for @accelerationSuccess.
  ///
  /// In en, this message translates to:
  /// **'Goal acceleration activated and allocations redistributed successfully ⚡'**
  String get accelerationSuccess;

  /// No description provided for @deleteGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Goal'**
  String get deleteGoalTitle;

  /// No description provided for @deleteGoalConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to permanently delete the goal \"{name}\" and its contribution history?'**
  String deleteGoalConfirm(Object name);

  /// No description provided for @confirmDelete.
  ///
  /// In en, this message translates to:
  /// **'Confirm Delete'**
  String get confirmDelete;

  /// No description provided for @deleteGoalSuccess.
  ///
  /// In en, this message translates to:
  /// **'Goal deleted successfully'**
  String get deleteGoalSuccess;

  /// No description provided for @expectedDuration.
  ///
  /// In en, this message translates to:
  /// **'Expected: {months} months'**
  String expectedDuration(Object months);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
