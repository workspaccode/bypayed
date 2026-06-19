import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz_data;

/// Core notification service — initialized in Phase 1, used by all features.
///
/// Handles scheduling and cancelling local notifications for:
/// - Debt/installment reminders (7 days, 3 days, 1 day, overdue)
/// - Budget alerts (70%, 90%, 100%)
/// - Supply renewal reminders (3 days before)
/// - Salary day ritual trigger
class NotificationService {
  static final NotificationService _instance = NotificationService._();
  factory NotificationService() => _instance;
  NotificationService._();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  // ── Channel IDs ──
  static const String _debtChannelId = 'debt_reminders';
  static const String _budgetChannelId = 'budget_alerts';
  static const String _supplyChannelId = 'supply_renewals';
  static const String _salaryChannelId = 'salary_ritual';

  // ── Notification ID Ranges ──
  // Debts: 1000-1999
  // Budget: 2000-2999
  // Supplies: 3000-3999
  // Salary: 4000-4999
  static int debtNotificationId(int debtId, int daysBefore) =>
      1000 + (debtId * 10) + daysBefore;
  static int budgetNotificationId(int budgetId) => 2000 + budgetId;
  static int supplyNotificationId(int supplyId) => 3000 + supplyId;
  static int salaryNotificationId(int incomeId) => 4000 + incomeId;

  Future<void> initialize() async {
    if (_initialized) return;

    tz_data.initializeTimeZones();

    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _plugin.initialize(
      settings,
      onDidReceiveNotificationResponse: _onNotificationTap,
    );

    await _createChannels();
    _initialized = true;
  }

  Future<void> _createChannels() async {
    final androidPlugin =
        _plugin.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    if (androidPlugin != null) {
      await androidPlugin.createNotificationChannel(
        const AndroidNotificationChannel(
          _debtChannelId,
          'تذكيرات الأقساط',
          description: 'تنبيهات مواعيد سداد الأقساط',
          importance: Importance.high,
        ),
      );
      await androidPlugin.createNotificationChannel(
        const AndroidNotificationChannel(
          _budgetChannelId,
          'تنبيهات الميزانية',
          description: 'تحذيرات حدود الإنفاق',
          importance: Importance.high,
        ),
      );
      await androidPlugin.createNotificationChannel(
        const AndroidNotificationChannel(
          _supplyChannelId,
          'تجديد المستلزمات',
          description: 'تذكيرات تجديد الاشتراكات والمستلزمات',
          importance: Importance.defaultImportance,
        ),
      );
      await androidPlugin.createNotificationChannel(
        const AndroidNotificationChannel(
          _salaryChannelId,
          'يوم الراتب',
          description: 'تذكير بتوزيع الراتب',
          importance: Importance.high,
        ),
      );
    }
  }

  void _onNotificationTap(NotificationResponse response) {
    // TODO: Navigate to relevant page based on payload
    // Will be wired up when each feature integrates
  }

  // ── Debt Reminders ──

  /// Schedules reminders at 7 days, 3 days, 1 day before, and 1 day after
  Future<void> scheduleDebtReminders({
    required int debtId,
    required String debtName,
    required int dueDayOfMonth,
    required double amount,
  }) async {
    final now = DateTime.now();
    final dueDate = _nextDueDate(dueDayOfMonth, now);

    final reminders = [
      (days: 7, title: 'تذكير قسط', body: 'قسط "$debtName" بعد ٧ أيام — ${amount.toStringAsFixed(0)} ج.م'),
      (days: 3, title: 'اقترب موعد القسط', body: 'قسط "$debtName" بعد ٣ أيام — ${amount.toStringAsFixed(0)} ج.م'),
      (days: 1, title: 'غداً موعد القسط!', body: 'قسط "$debtName" غداً — ${amount.toStringAsFixed(0)} ج.م'),
      (days: 0, title: 'اليوم موعد القسط', body: 'قسط "$debtName" مستحق اليوم — ${amount.toStringAsFixed(0)} ج.م'),
    ];

    for (final reminder in reminders) {
      final scheduledDate = dueDate.subtract(Duration(days: reminder.days));
      if (scheduledDate.isAfter(now)) {
        await _scheduleNotification(
          id: debtNotificationId(debtId, reminder.days),
          channelId: _debtChannelId,
          title: reminder.title,
          body: reminder.body,
          scheduledDate: scheduledDate,
          payload: 'debt:$debtId',
        );
      }
    }

    // Overdue reminder (1 day after)
    final overdueDate = dueDate.add(const Duration(days: 1));
    if (overdueDate.isAfter(now)) {
      await _scheduleNotification(
        id: debtNotificationId(debtId, 8), // 8 = overdue marker
        channelId: _debtChannelId,
        title: '⚠️ قسط متأخر!',
        body: 'قسط "$debtName" لم يُسدد بعد — ${amount.toStringAsFixed(0)} ج.م',
        scheduledDate: overdueDate,
        payload: 'debt:$debtId:overdue',
      );
    }
  }

  Future<void> cancelDebtReminders(int debtId) async {
    for (final days in [0, 1, 3, 7, 8]) {
      await _plugin.cancel(debtNotificationId(debtId, days));
    }
  }

  // ── Budget Alerts ──

  Future<void> showBudgetAlert({
    required int budgetId,
    required double percentage,
    String? categoryName,
  }) async {
    final target = categoryName ?? 'الإجمالي';

    String title;
    String body;

    if (percentage >= 100) {
      title = '🔴 تجاوزت الحد!';
      body = 'تجاوزت حد الإنفاق لـ $target';
    } else if (percentage >= 90) {
      title = '🟠 تحذير: ٩٠٪';
      body = 'وصلت ٩٠٪ من ميزانية $target';
    } else if (percentage >= 70) {
      title = '🟡 اقتربت من الحد';
      body = 'وصلت ${percentage.toStringAsFixed(0)}٪ من ميزانية $target';
    } else {
      return; // No alert needed
    }

    await _showImmediateNotification(
      id: budgetNotificationId(budgetId),
      channelId: _budgetChannelId,
      title: title,
      body: body,
      payload: 'budget:$budgetId',
    );
  }

  // ── Supply Renewals ──

  Future<void> scheduleSupplyReminder({
    required int supplyId,
    required String supplyName,
    required DateTime nextDueDate,
    required double cost,
  }) async {
    final reminderDate = nextDueDate.subtract(const Duration(days: 3));
    final now = DateTime.now();

    if (reminderDate.isAfter(now)) {
      await _scheduleNotification(
        id: supplyNotificationId(supplyId),
        channelId: _supplyChannelId,
        title: 'تجديد قريب',
        body: '"$supplyName" يحتاج تجديد بعد ٣ أيام — ${cost.toStringAsFixed(0)} ج.م',
        scheduledDate: reminderDate,
        payload: 'supply:$supplyId',
      );
    }
  }

  Future<void> cancelSupplyReminder(int supplyId) async {
    await _plugin.cancel(supplyNotificationId(supplyId));
  }

  // ── Salary Day ──

  Future<void> scheduleSalaryDayReminder({
    required int incomeId,
    required String sourceName,
    required int dayOfMonth,
  }) async {
    final now = DateTime.now();
    final salaryDate = _nextDueDate(dayOfMonth, now);

    if (salaryDate.isAfter(now)) {
      await _scheduleNotification(
        id: salaryNotificationId(incomeId),
        channelId: _salaryChannelId,
        title: '💰 يوم الراتب!',
        body: 'هل استلمت "$sourceName"؟ ابدأ توزيع راتبك الآن',
        scheduledDate: salaryDate,
        payload: 'salary:$incomeId',
      );
    }
  }

  // ── Private Helpers ──

  DateTime _nextDueDate(int dayOfMonth, DateTime from) {
    var year = from.year;
    var month = from.month;

    // Clamp day to valid range for the month
    final daysInMonth = DateTime(year, month + 1, 0).day;
    final day = dayOfMonth > daysInMonth ? daysInMonth : dayOfMonth;

    var dueDate = DateTime(year, month, day, 9, 0); // 9 AM

    if (dueDate.isBefore(from) || dueDate.isAtSameMomentAs(from)) {
      month++;
      if (month > 12) {
        month = 1;
        year++;
      }
      final nextDaysInMonth = DateTime(year, month + 1, 0).day;
      final nextDay =
          dayOfMonth > nextDaysInMonth ? nextDaysInMonth : dayOfMonth;
      dueDate = DateTime(year, month, nextDay, 9, 0);
    }

    return dueDate;
  }

  Future<void> _scheduleNotification({
    required int id,
    required String channelId,
    required String title,
    required String body,
    required DateTime scheduledDate,
    String? payload,
  }) async {
    await _plugin.zonedSchedule(
      id,
      title,
      body,
      tz.TZDateTime.from(scheduledDate, tz.local),
      NotificationDetails(
        android: AndroidNotificationDetails(
          channelId,
          channelId,
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: const DarwinNotificationDetails(),
      ),
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      payload: payload,
    );
  }

  Future<void> _showImmediateNotification({
    required int id,
    required String channelId,
    required String title,
    required String body,
    String? payload,
  }) async {
    await _plugin.show(
      id,
      title,
      body,
      NotificationDetails(
        android: AndroidNotificationDetails(
          channelId,
          channelId,
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: const DarwinNotificationDetails(),
      ),
      payload: payload,
    );
  }

  Future<void> cancelAll() async {
    await _plugin.cancelAll();
  }
}
