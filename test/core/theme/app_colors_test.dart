import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bypayed/core/theme/app_colors.dart';

void main() {
  group('AppColors Tests', () {
    test('Verify primary color code', () {
      expect(AppColors.primary, const Color(0xFF01696F));
    });

    test('Verify semantic light background color code', () {
      expect(AppColors.bgLight, const Color(0xFFF7F6F2));
    });

    test('Verify financial specific goal color code', () {
      expect(AppColors.goal, const Color(0xFF006494));
    });

    test('Verify alpha conversion helper returns correct opacity', () {
      final originalColor = const Color(0xFF01696F);
      final transparentColor = AppColors.withAlpha(originalColor, 0.5);
      expect(transparentColor.a, closeTo(0.5, 0.01));
    });
  });
}
