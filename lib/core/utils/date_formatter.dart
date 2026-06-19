import 'package:bypayed/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

/// Smart date formatter for transaction display.
class DateFormatter {
  static String formatTransactionDate(DateTime date, BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final dateOnly = DateTime(date.year, date.month, date.day);

    final timeFormat = DateFormat('h:mm a', 'ar');
    final time = timeFormat.format(date);

    if (dateOnly == today) {
      return '${l10n.today} • $time';
    } else if (dateOnly == yesterday) {
      return '${l10n.yesterday} • $time';
    } else if (date.year == now.year) {
      final dayMonth = DateFormat('d MMMM', 'ar').format(date);
      return '$dayMonth • $time';
    } else {
      final dayMonthYear = DateFormat('d MMMM y', 'ar').format(date);
      return '$dayMonthYear • $time';
    }
  }

  /// Returns a group key for date grouping.
  static String groupKey(DateTime date, BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final dateOnly = DateTime(date.year, date.month, date.day);

    if (dateOnly == today) {
      return l10n.today;
    } else if (dateOnly == yesterday) {
      return l10n.yesterday;
    } else if (date.year == now.year) {
      return DateFormat('d MMMM', 'ar').format(date);
    } else {
      return DateFormat('d MMMM y', 'ar').format(date);
    }
  }
}
