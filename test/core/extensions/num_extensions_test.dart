import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bypayed/core/extensions/num_extensions.dart';

void main() {
  group('NumSpacing Tests', () {
    test('Verify SizedBox height shortcut', () {
      final sizeBox = 16.h;
      expect(sizeBox.height, 16.0);
      expect(sizeBox.width, isNull);
    });

    test('Verify SizedBox width shortcut', () {
      final sizeBox = 24.w;
      expect(sizeBox.width, 24.0);
      expect(sizeBox.height, isNull);
    });

    test('Verify EdgeInsets all shortcut', () {
      final padding = 8.all;
      expect(padding, const EdgeInsets.all(8.0));
    });

    test('Verify EdgeInsets symmetric horizontal shortcut', () {
      final padding = 12.hPadding;
      expect(padding, const EdgeInsets.symmetric(horizontal: 12.0));
    });

    test('Verify BorderRadius circular shortcut', () {
      final radius = 10.radius;
      expect(radius, BorderRadius.circular(10.0));
    });
  });

  group('WidgetSpacing Tests', () {
    testWidgets('Verify padAll wraps widget in Padding', (WidgetTester tester) async {
      final widget = const SizedBox().padAll(16.0);
      await tester.pumpWidget(Directionality(
        textDirection: TextDirection.ltr,
        child: widget,
      ));

      final paddingFinder = find.byType(Padding);
      expect(paddingFinder, findsOneWidget);

      final Padding paddingWidget = tester.widget(paddingFinder);
      expect(paddingWidget.padding, const EdgeInsets.all(16.0));
    });
  });
}
