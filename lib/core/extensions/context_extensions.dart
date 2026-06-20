import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

extension ThemeContext on BuildContext {
  // Colors
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  Color get primaryColor      => colorScheme.primary;
  Color get bgColor           => Theme.of(this).scaffoldBackgroundColor;
  Color get surfaceColor      => colorScheme.surface;
  Color get textColor         => colorScheme.onSurface;
  Color get textMuted => isDark ? AppColors.textMutedDark : AppColors.textMutedLight;
  Color get borderColor => isDark ? AppColors.borderDark  : AppColors.borderLight;

  // Navigation
  void pop<T>([T? result]) => Navigator.of(this).pop(result);

  // SnackBar
  void showSnack(String msg, {bool isError = false}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: isError ? AppColors.error : AppColors.primary,
        behavior: SnackBarBehavior.floating,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
      ),
    );
  }

  // Private for isDark (used internally)
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}
