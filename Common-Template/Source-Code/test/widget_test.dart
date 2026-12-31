import 'package:flutter_test/flutter_test.dart';
import 'package:platecraft/main.dart';

void main() {
  testWidgets('PlateCraft shows splash then 3-tab navigation shell',
      (WidgetTester tester) async {
    await tester.pumpWidget(const PlateCraftApp());

    expect(find.text('PlateCraft'), findsOneWidget);
    expect(find.text('Everyday meal proportion guide'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pumpAndSettle();

    expect(find.text('Build a balanced plate for your next meal.'), findsOneWidget);
    expect(find.text('Build Plate'), findsOneWidget);
    expect(find.text('Saved Plans'), findsOneWidget);
    expect(find.text('Tips'), findsOneWidget);
  });

  testWidgets('Plate proportions and food selection respond to input',
      (WidgetTester tester) async {
    await tester.pumpWidget(const PlateCraftApp());
    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Muscle gain'));
    await tester.pumpAndSettle();
    expect(find.textContaining('35% protein'), findsOneWidget);

    await tester.tap(find.text('Roasted broccoli'));
    await tester.pumpAndSettle();
    expect(find.text('On your plate'), findsOneWidget);
    expect(find.text('Roasted broccoli'), findsWidgets);

    await tester.tap(find.text('Save this plate'));
    await tester.pumpAndSettle();
    expect(find.text('Plate saved to Saved Plans'), findsOneWidget);
  });
}
