import 'package:flutter_test/flutter_test.dart';
import 'package:roomcalc/main.dart';

void main() {
  testWidgets('RoomCalc page shows its title', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('RoomCalc'), findsOneWidget);
  });
}
