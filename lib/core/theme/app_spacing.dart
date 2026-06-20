import 'package:flutter/material.dart';

class AppSpacing {
  AppSpacing._();

  // 4px base unit
  static const double s1  = 4;
  static const double s2  = 8;
  static const double s3  = 12;
  static const double s4  = 16;
  static const double s5  = 20;
  static const double s6  = 24;
  static const double s8  = 32;
  static const double s10 = 40;
  static const double s12 = 48;
  static const double s16 = 64;
  static const double s20 = 80;
  static const double s24 = 96;

  // Semantic aliases
  static const double cardPadding     = s4;
  static const double pagePadding     = s4;
  static const double sectionGap      = s8;
  static const double itemGap         = s3;
  static const double iconGap         = s2;
  static const double inputPadding    = s3;
  static const double chipPadding     = s2;
  static const double bottomNavHeight = bottomSafeArea; // alignment with previous name

  // ── Backward-Compatible Aliases ──
  static const double space1 = s1;
  static const double space2 = s2;
  static const double space3 = s3;
  static const double space4 = s4;
  static const double space5 = s5;
  static const double space6 = s6;
  static const double space7 = 28.0;
  static const double space8 = s8;
  static const double space10 = s10;

  static const double screenHorizontal = 20.0;
  static const double screenHorizontalMax = 24.0;
  static const double sectionGapLarge = 32.0;
  static const double bottomSafeArea = 112.0;
  static const double contentWidth = 350.0;

  static const EdgeInsets screenPadding = EdgeInsets.symmetric(
    horizontal: screenHorizontal,
  );
  static const EdgeInsets cardPaddingCompact = EdgeInsets.all(space5);
  static const EdgeInsets rowPadding = EdgeInsets.symmetric(
    horizontal: space5,
    vertical: space4,
  );
  static const EdgeInsets sectionMargin = EdgeInsets.only(bottom: sectionGap);
  static const EdgeInsets contentInset = EdgeInsets.symmetric(
    horizontal: space6,
  );
}
