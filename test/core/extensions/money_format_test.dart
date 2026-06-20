import 'package:flutter_test/flutter_test.dart';
import 'package:bypayed/core/extensions/string_extensions.dart';

void main() {
  group('MoneyFormat Tests', () {
    test('Verify standard money formatting', () {
      final value = 1500.5;
      expect(value.toMoney, '1,500.5 ج.م');
    });

    test('Verify standard money formatting with integer value', () {
      final value = 1500.0;
      expect(value.toMoney, '1,500 ج.م');
    });

    test('Verify percentage formatting', () {
      final value = 0.85;
      expect(value.toPercent, '85%');
    });

    test('Verify compact formatting for thousands', () {
      final value = 2500.0;
      expect(value.toCompact, '2.5K');
    });

    test('Verify compact formatting for millions', () {
      final value = 3200000.0;
      expect(value.toCompact, '3.2M');
    });

    test('Verify compact formatting for small values', () {
      final value = 450.0;
      expect(value.toCompact, '450');
    });

    test('Verify Arabic money formatting contains currency symbol', () {
      final value = 1500.0;
      expect(value.toArabicMoney, contains('ج.م'));
    });
  });
}
