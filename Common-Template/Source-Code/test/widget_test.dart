import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:platecraft/main.dart';

void main() {
  testWidgets('PlateCraft shows splash then 4-tab navigation shell',
      (WidgetTester tester) async {
    await tester.pumpWidget(const PlateCraftApp());

    expect(find.text('PlateCraft'), findsOneWidget);
    expect(find.text('Everyday meal proportion guide'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pumpAndSettle();

    expect(find.text('Build a balanced plate for your next meal.'), findsOneWidget);
    expect(
      find.descendant(of: find.byType(NavigationBar), matching: find.text('Build Plate')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: find.byType(NavigationBar), matching: find.text('Saved Plans')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: find.byType(NavigationBar), matching: find.text('Daily Balance')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: find.byType(NavigationBar), matching: find.text('Tips')),
      findsOneWidget,
    );
  });

  testWidgets('Plate proportions, foods, saving, and daily balance respond to input',
      (WidgetTester tester) async {
    await tester.pumpWidget(const PlateCraftApp());
    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Muscle gain'));
    await tester.pumpAndSettle();
    expect(find.textContaining('35% protein'), findsWidgets);

    await tester.ensureVisible(find.text('Roasted broccoli'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Roasted broccoli'));
    await tester.pumpAndSettle();
    expect(find.text('On your plate'), findsOneWidget);
    expect(find.text('Roasted broccoli'), findsWidgets);

    await tester.ensureVisible(find.text('Save plate'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save plate'));
    await tester.pumpAndSettle();
    expect(find.text('Plate saved to Saved Plans'), findsOneWidget);

    await tester.ensureVisible(find.text('Add to today'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add to today'));
    await tester.pumpAndSettle();

    await tester.tap(find.descendant(
      of: find.byType(NavigationBar),
      matching: find.text('Daily Balance'),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Day at a glance'), findsOneWidget);
    expect(find.text('1 of 3 meals'), findsOneWidget);
  });
}
