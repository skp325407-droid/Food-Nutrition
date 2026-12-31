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
}
