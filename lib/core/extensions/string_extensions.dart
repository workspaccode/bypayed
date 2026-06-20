import 'package:intl/intl.dart';

extension MoneyFormat on double {
  // 1500.0 → "١٬٥٠٠ ج.م"
  String get toArabicMoney {
    final formatter = NumberFormat('#,##0', 'ar');
    return '${formatter.format(this)} ج.م';
  }

  // 1500.0 → "1,500 ج.م"
  String get toMoney {
    final formatter = NumberFormat('#,##0.##');
    return '${formatter.format(this)} ج.م';
  }

  // للنسب المئوية
  String get toPercent => '${(this * 100).toStringAsFixed(0)}%';

  // للأرقام الكبيرة: 1500 → "1.5K"
  String get toCompact {
    if (this >= 1000000) return '${(this / 1000000).toStringAsFixed(1)}M';
    if (this >= 1000)    return '${(this / 1000).toStringAsFixed(1)}K';
    return toStringAsFixed(0);
  }
}
