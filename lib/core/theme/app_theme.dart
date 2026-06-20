import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_typography.dart';
import 'app_radius.dart';
import 'app_spacing.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get light => _buildTheme(isDark: false);
  static ThemeData get dark  => _buildTheme(isDark: true);

  // Backward compatibility alias
  static ThemeData get lightTheme => light;

  static ThemeData _buildTheme({required bool isDark}) {
    final bg      = isDark ? AppColors.bgDark          : AppColors.bgLight;
    final surface = isDark ? AppColors.surfaceDark     : AppColors.surfaceLight;
    final text    = isDark ? AppColors.textDark        : AppColors.textLight;
    final muted   = isDark ? AppColors.textMutedDark   : AppColors.textMutedLight;
    final border  = isDark ? AppColors.borderDark      : AppColors.borderLight;

    final colorScheme = ColorScheme(
      brightness:      isDark ? Brightness.dark : Brightness.light,
      primary:         AppColors.primary,
      onPrimary:       Colors.white,
      secondary:       AppColors.goal,
      onSecondary:     Colors.white,
      surface:         surface,
      onSurface:       text,
      error:           isDark ? AppColors.errorDark : AppColors.error,
      onError:         Colors.white,
    );

    return ThemeData(
      useMaterial3:    true,
      colorScheme:     colorScheme,
      scaffoldBackgroundColor: bg,
      fontFamily:      'Cairo',

      // AppBar
      appBarTheme: AppBarTheme(
        backgroundColor:  surface,
        foregroundColor:  text,
        elevation:        0,
        centerTitle:      false,
        titleTextStyle:   AppTypography.pageTitle.copyWith(color: text),
      ),

      // Card
      cardTheme: CardThemeData(
        color:        surface,
        elevation:    0,
        shape:        RoundedRectangleBorder(
          borderRadius: AppRadius.bXl,
          side:         BorderSide(color: border, width: 1),
        ),
        margin: EdgeInsets.zero,
      ),

      // Input
      inputDecorationTheme: InputDecorationTheme(
        filled:           true,
        fillColor:        surface,
        contentPadding:   const EdgeInsets.symmetric(
          horizontal: AppSpacing.s4,
          vertical:   AppSpacing.s3,
        ),
        border: OutlineInputBorder(
          borderRadius: AppRadius.bLg,
          borderSide:   BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.bLg,
          borderSide:   BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.bLg,
          borderSide:   const BorderSide(color: AppColors.primary, width: 1.5),
        ),
        hintStyle: AppTypography.body.copyWith(color: muted),
      ),

      // ElevatedButton
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor:   AppColors.primary,
          foregroundColor:   Colors.white,
          elevation:         0,
          padding:           const EdgeInsets.symmetric(
            horizontal: AppSpacing.s6,
            vertical:   AppSpacing.s3,
          ),
          shape:             const RoundedRectangleBorder(
            borderRadius: AppRadius.bLg,
          ),
          textStyle: AppTypography.bodyMedium,
        ),
      ),

      // NavigationBar
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor:     surface,
        indicatorColor:      AppColors.primaryHighlight,
        labelTextStyle:      WidgetStateProperty.resolveWith((states) =>
          AppTypography.caption.copyWith(
            color: states.contains(WidgetState.selected)
                ? AppColors.primary
                : muted,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith((states) =>
          IconThemeData(
            color: states.contains(WidgetState.selected)
                ? AppColors.primary
                : muted,
            size: 22,
          ),
        ),
      ),

      // Divider
      dividerTheme: DividerThemeData(
        color:     border,
        thickness: 1,
        space:     1,
      ),
    );
  }
}
