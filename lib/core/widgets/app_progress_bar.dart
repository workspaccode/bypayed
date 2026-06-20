import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_radius.dart';

class AppProgressBar extends StatelessWidget {
  final double value;      // 0.0 - 1.0
  final double? height;
  final Color? color;      // لو null → يختار حسب القيمة تلقائياً

  const AppProgressBar({
    super.key,
    required this.value,
    this.height,
    this.color,
  });

  Color _resolveColor() {
    if (color != null) return color!;
    if (value < 0.7)  return AppColors.alertSafe;
    if (value < 0.9)  return AppColors.alertWarning;
    if (value < 1.0)  return AppColors.alertDanger;
    return AppColors.alertCritical;
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: AppRadius.bFull,
      child: LinearProgressIndicator(
        value:            value.clamp(0.0, 1.0),
        minHeight:        height ?? 6,
        backgroundColor:  _resolveColor().withValues(alpha: 0.15),
        valueColor:       AlwaysStoppedAnimation(_resolveColor()),
      ),
    );
  }
}
