import 'package:flutter_test/flutter_test.dart';
import 'package:uict_connect/main.dart';

void main() {
  testWidgets('App launches smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const UICTConnectApp());
    await tester.pump();
    expect(find.text('UICT Connect'), findsAny);
  });
}
