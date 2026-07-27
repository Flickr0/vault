import 'package:flutter_test/flutter_test.dart';

import 'package:vault/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const VaultApp());
    await tester.pumpAndSettle();
  });
}
