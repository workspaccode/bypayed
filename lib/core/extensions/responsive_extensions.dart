import 'package:flutter/material.dart';

enum ScreenSize { mobile, tablet, desktop }

extension ResponsiveContext on BuildContext {
  double get screenWidth  => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;

  // Breakpoints
  bool get isMobile  => screenWidth < 600;
  bool get isTablet  => screenWidth >= 600 && screenWidth < 1024;
  bool get isDesktop => screenWidth >= 1024;

  ScreenSize get screenSize {
    if (isMobile)  return ScreenSize.mobile;
    if (isTablet)  return ScreenSize.tablet;
    return ScreenSize.desktop;
  }

  // Responsive value
  T responsive<T>({
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    if (isDesktop) return desktop ?? tablet ?? mobile;
    if (isTablet)  return tablet ?? mobile;
    return mobile;
  }

  // Adaptive padding
  EdgeInsets get pagePadding => EdgeInsets.symmetric(
    horizontal: responsive(mobile: 16, tablet: 24, desktop: 32),
    vertical:   responsive(mobile: 16, tablet: 20, desktop: 24),
  );

  // Grid columns
  int get gridColumns => responsive(mobile: 1, tablet: 2, desktop: 3);

  // Card grid cross-axis count
  int cardCrossAxisCount({int mobile = 2, int tablet = 3, int desktop = 4}) =>
      responsive(mobile: mobile, tablet: tablet, desktop: desktop);

  // Font scaling
  double get fontScale => MediaQuery.textScalerOf(this).scale(1.0);

  // Safe area
  double get bottomPadding => MediaQuery.paddingOf(this).bottom;
  double get topPadding    => MediaQuery.paddingOf(this).top;

  // Quick checks
  bool get isRTL => Directionality.of(this) == TextDirection.rtl;
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}
