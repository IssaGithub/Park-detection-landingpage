import 'package:flutter_test/flutter_test.dart';
import 'package:media_balance_app/main.dart';

void main() {
  testWidgets('App loads and shows loading screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MediaBalanceApp());

    expect(find.text('MedienBalance'), findsOneWidget);
    expect(find.text('Finde dein Gleichgewicht'), findsOneWidget);
  });
}
