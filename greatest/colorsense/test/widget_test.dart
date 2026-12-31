import 'package:flutter_test/flutter_test.dart';
import 'package:colorsense/main.dart';

void main() {
  testWidgets('App renders splash', (WidgetTester tester) async {
    await tester.pumpWidget(const ColorSenseApp());
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.textContaining('Color'), findsWidgets);
    expect(find.text('Welcome, Little Explorer!'), findsOneWidget);

    // Advance past the splash timer so no pending timers remain.
    await tester.pump(const Duration(milliseconds: 4000));
    await tester.pump(const Duration(milliseconds: 800));
  });
}
