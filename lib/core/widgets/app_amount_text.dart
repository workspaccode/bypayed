import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import '../extensions/string_extensions.dart';

enum AmountTextStyle { large, small }

class AppAmountText extends StatelessWidget {
  final double amount;
  final AmountTextStyle style;
  final Color? color;
  final bool useArabic;

  const AppAmountText({
    super.key,
    required this.amount,
    this.style = AmountTextStyle.large,
    this.color,
    this.useArabic = false,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = style == AmountTextStyle.large 
        ? AppTypography.amount 
        : AppTypography.amountSmall;
        
    final formattedText = useArabic ? amount.toArabicMoney : amount.toMoney;
    
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final defaultColor = isDark ? AppColors.textDark : AppColors.textLight;

    return Text(
      formattedText,
      style: textStyle.copyWith(
        color: color ?? defaultColor,
      ),
    );
  }
}
