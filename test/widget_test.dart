import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab15/main.dart';
import 'package:lab15/function_calculator.dart';

void main() {
  // 1. UNIT TEST
  group('FunctionCalculator Tests', () {
    test('Calculates y = 90/x^2 + x correctly', () {
      final calculator = FunctionCalculator();

      // Перевірка при x = 3
      // y = 90 / (3^2) + 3 = 90 / 9 + 3 = 10 + 3 = 13
      expect(calculator.calculate(3), 13.0);

      // Перевірка при x = 1
      // y = 90 / 1 + 1 = 91
      expect(calculator.calculate(1), 91.0);
    });
  });

  // WIDGET TESTS
  testWidgets('App UI requirements verification', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // 2. Перевірка наявності віджету з текстом заголовка
    expect(find.text("IPZ-32: Artem's last Flutter App"), findsOneWidget);

    // 3. Перевірка наявності FloatingActionButton з іконкою pets
    final fabFinder = find.byType(FloatingActionButton);
    expect(fabFinder, findsOneWidget);

    final iconFinder = find.widgetWithIcon(FloatingActionButton, Icons.pets);
    expect(iconFinder, findsOneWidget);

    // 4. Перевірка правильності кроку лічильника (+5)

    // Спочатку лічильник має бути 0
    expect(find.text('0'), findsOneWidget);

    // Натискаємо кнопку
    await tester.tap(fabFinder);
    await tester.pump(); // Чекаємо завершення анімації

    // Лічильник має стати 5
    expect(find.text('0'), findsNothing);
    expect(find.text('5'), findsOneWidget);

    // Натискаємо ще раз
    await tester.tap(fabFinder);
    await tester.pump();

    // Лічильник має стати 10
    expect(find.text('10'), findsOneWidget);
  });
}