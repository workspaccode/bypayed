import 'package:flutter/material.dart';

class AppTypography {
  AppTypography._();

  // Font family
  static const String _fontFamily = 'Cairo'; // عربي ممتاز

  // Scale (fluid-inspired)
  static const double xs   = 11;
  static const double sm   = 13;
  static const double base = 15;
  static const double lg   = 17;
  static const double xl   = 20;
  static const double xl2  = 24;
  static const double xl3  = 30;
  static const double xl4  = 36;

  // Styles جاهزة
  static const TextStyle heroTitle = TextStyle(
    fontFamily: _fontFamily,
    fontSize: xl3,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    height: 1.2,
  );

  static const TextStyle pageTitle = TextStyle(
    fontFamily: _fontFamily,
    fontSize: xl2,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.3,
    height: 1.25,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontFamily: _fontFamily,
    fontSize: xl,
    fontWeight: FontWeight.w600,
    height: 1.3,
  );

  static const TextStyle cardTitle = TextStyle(
    fontFamily: _fontFamily,
    fontSize: lg,
    fontWeight: FontWeight.w600,
    height: 1.35,
  );

  static const TextStyle body = TextStyle(
    fontFamily: _fontFamily,
    fontSize: base,
    fontWeight: FontWeight.w400,
    height: 1.6,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: _fontFamily,
    fontSize: base,
    fontWeight: FontWeight.w500,
    height: 1.5,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: _fontFamily,
    fontSize: sm,
    fontWeight: FontWeight.w400,
    height: 1.4,
  );

  static const TextStyle label = TextStyle(
    fontFamily: _fontFamily,
    fontSize: xs,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
    height: 1.3,
  );

  static const TextStyle amount = TextStyle(
    fontFamily: _fontFamily,
    fontSize: xl2,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    height: 1.2,
    // tabular nums للأرقام المالية
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static const TextStyle amountSmall = TextStyle(
    fontFamily: _fontFamily,
    fontSize: lg,
    fontWeight: FontWeight.w600,
    fontFeatures: [FontFeature.tabularFigures()],
  );
}
