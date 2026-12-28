import 'package:casediary/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App builds smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const CaseDiaryApp());
    expect(find.text('CaseDiary'), findsOneWidget);
  });
}
