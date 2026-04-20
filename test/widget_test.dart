import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hali_saha_app/app.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(child: HaliSahaApp()),
    );
    await tester.pumpAndSettle();
    expect(find.text('Kadrolar'), findsOneWidget);
  });
}
