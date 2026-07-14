import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mani_cabs/main.dart';

void main() {
  testWidgets('App landing page verification test', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: ManiCabsApp(),
      ),
    );

    expect(find.text('Mani Cabs'), findsOneWidget);
  });
}
