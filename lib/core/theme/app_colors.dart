import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ── Primary (Teal) ──
  static const primary        = Color(0xFF01696F);
  static const primaryHover   = Color(0xFF0C4E54);
  static const primaryActive  = Color(0xFF0F3638);
  static const primaryHighlight = Color(0xFFCEDCD8);

  // ── Light Surfaces ──
  static const bgLight         = Color(0xFFF7F6F2);
  static const surfaceLight    = Color(0xFFF9F8F5);
  static const surface2Light   = Color(0xFFFBFBF9);
  static const surfaceOffLight = Color(0xFFF3F0EC);
  static const dividerLight    = Color(0xFFDCD9D5);
  static const borderLight     = Color(0xFFD4D1CA);

  // ── Dark Surfaces ──
  static const bgDark          = Color(0xFF171614);
  static const surfaceDark     = Color(0xFF1C1B19);
  static const surface2Dark    = Color(0xFF201F1D);
  static const surfaceOffDark  = Color(0xFF1D1C1A);
  static const dividerDark     = Color(0xFF262523);
  static const borderDark      = Color(0xFF393836);

  // ── Text Light ──
  static const textLight       = Color(0xFF28251D);
  static const textMutedLight  = Color(0xFF7A7974);
  static const textFaintLight  = Color(0xFFBAB9B4);

  // ── Text Dark ──
  static const textDark        = Color(0xFFCDCCCA);
  static const textMutedDark   = Color(0xFF797876);
  static const textFaintDark   = Color(0xFF5A5957);

  // ── Semantic ──
  static const success         = Color(0xFF437A22);
  static const successDark     = Color(0xFF6DAA45);
  static const warning         = Color(0xFF964219);
  static const warningDark     = Color(0xFFBB653B);
  static const error           = Color(0xFFA12C7B);
  static const errorDark       = Color(0xFFD163A7);

  // ── Financial Specific ──
  static const income          = Color(0xFF437A22);   // أخضر للدخل
  static const expense         = Color(0xFFA12C7B);   // أحمر للمصروف
  static const debt            = Color(0xFF964219);   // برتقالي للديون
  static const goal            = Color(0xFF006494);   // أزرق للأهداف
  static const supply          = Color(0xFF7A39BB);   // بنفسجي للمستلزمات
  static const salaryDay       = Color(0xFF01696F);   // teal ليوم الراتب

  // ── Budget Alert Levels ──
  static const alertSafe       = Color(0xFF437A22);
  static const alertWarning    = Color(0xFFD19900);
  static const alertDanger     = Color(0xFF964219);
  static const alertCritical   = Color(0xFFA12C7B);

  // ── Backward-Compatible Aliases ──
  static const Color background = bgLight;
  static const Color surface = surfaceLight;
  static const Color card = surfaceLight;
  static const Color cardSecondary = surface2Light;
  static const Color border = borderLight;
  static const Color muted = surfaceOffLight;
  static const Color mutedForeground = textMutedLight;
  static const Color foreground = textLight;
  static const Color foregroundSecondary = textMutedLight;
  static const Color primaryForeground = Colors.white;
  static const Color secondary = goal;
  static const Color secondaryForeground = Colors.white;
  static const Color destructive = error;
  static const Color destructiveForeground = Colors.white;

  static const Color gradientHeroStart = primary;
  static const Color gradientHeroMid = primaryHover;
  static const Color gradientHeroEnd = primaryHighlight;

  static const Color gradientCtaStart = primary;
  static const Color gradientCtaEnd = goal;

  static const List<Color> heroGradient = [
    gradientHeroStart,
    gradientHeroMid,
    gradientHeroEnd,
  ];

  static const List<Color> ctaGradient = [
    gradientCtaStart,
    gradientCtaEnd,
  ];

  static const Color primary10 = Color(0x1A01696F);
  static const Color primary25 = Color(0x4001696F);
  static const Color border50 = Color(0x80D4D1CA);
  static const Color border45 = Color(0x73D4D1CA);
  static const Color white20 = Color(0x33FFFFFF);
  static const Color white90 = Color(0xE6FFFFFF);
  static const Color card95 = Color(0xF2F9F8F5);
  static const Color fabGlow = Color(0x80CEDCD8);

  static Color withAlpha(Color color, double opacity) {
    return color.withValues(alpha: opacity);
  }

  static Color primaryAlpha(double opacity) => withAlpha(primary, opacity);

  static const LinearGradient heroGradientLinear = LinearGradient(
    colors: heroGradient,
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient ctaGradientLinear = LinearGradient(
    colors: ctaGradient,
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
