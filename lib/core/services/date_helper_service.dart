/// Date utilities used across features.
///
/// Provides helpers for remaining days in month, due date calculations,
/// and month boundary checks.
class DateHelperService {
  /// Returns the number of remaining days in the current month (including today).
  int remainingDaysInMonth([DateTime? from]) {
    final now = from ?? DateTime.now();
    final lastDay = DateTime(now.year, now.month + 1, 0).day;
    return lastDay - now.day + 1;
  }

  /// Returns total days in the given month.
  int daysInMonth(int year, int month) {
    return DateTime(year, month + 1, 0).day;
  }

  /// Returns the start of the current month.
  DateTime startOfMonth([DateTime? from]) {
    final now = from ?? DateTime.now();
    return DateTime(now.year, now.month, 1);
  }

  /// Returns the end of the current month (last day at 23:59:59).
  DateTime endOfMonth([DateTime? from]) {
    final now = from ?? DateTime.now();
    return DateTime(now.year, now.month + 1, 0, 23, 59, 59);
  }

  /// Returns the next occurrence of a specific day in the month.
  ///
  /// If the day has already passed this month, returns next month's date.
  DateTime nextOccurrence(int dayOfMonth, [DateTime? from]) {
    final now = from ?? DateTime.now();
    var year = now.year;
    var month = now.month;

    final daysInCurrentMonth = DateTime(year, month + 1, 0).day;
    final clampedDay =
        dayOfMonth > daysInCurrentMonth ? daysInCurrentMonth : dayOfMonth;

    var target = DateTime(year, month, clampedDay);

    if (target.isBefore(now) || target.isAtSameMomentAs(now)) {
      month++;
      if (month > 12) {
        month = 1;
        year++;
      }
      final daysInNextMonth = DateTime(year, month + 1, 0).day;
      final nextClampedDay =
          dayOfMonth > daysInNextMonth ? daysInNextMonth : dayOfMonth;
      target = DateTime(year, month, nextClampedDay);
    }

    return target;
  }

  /// Checks if the given [dayOfMonth] is today (± [tolerance] days).
  ///
  /// Used for salary day ritual trigger.
  bool isDayNearToday(int dayOfMonth, {int tolerance = 1}) {
    final now = DateTime.now();
    final diff = (now.day - dayOfMonth).abs();
    return diff <= tolerance;
  }

  /// Returns the percentage of the month that has elapsed.
  double monthElapsedPercentage([DateTime? from]) {
    final now = from ?? DateTime.now();
    final totalDays = daysInMonth(now.year, now.month);
    return (now.day / totalDays) * 100;
  }

  /// Checks if two dates are in the same month/year.
  bool isSameMonth(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month;
  }

  /// Returns month name in Arabic.
  String arabicMonthName(int month) {
    const months = [
      'يناير',
      'فبراير',
      'مارس',
      'أبريل',
      'مايو',
      'يونيو',
      'يوليو',
      'أغسطس',
      'سبتمبر',
      'أكتوبر',
      'نوفمبر',
      'ديسمبر',
    ];
    return months[(month - 1) % 12];
  }
}
