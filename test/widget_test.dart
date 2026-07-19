import 'package:flutter_test/flutter_test.dart';
import 'package:bembabot/app.dart';

void main() {
  testWidgets('App renders', (WidgetTester tester) async {
    await tester.pumpWidget(const BembaBotApp());
    expect(find.text('BembaBot'), findsWidgets);
  });
}
