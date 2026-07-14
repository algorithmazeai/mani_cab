import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mani_cabs/core/theme/app_theme.dart';
import 'package:mani_cabs/features/mapping/presentation/screens/home_screen.dart';
import 'package:mani_cabs/features/mapping/presentation/widgets/route_map.dart';
import 'package:mani_cabs/features/mapping/presentation/widgets/booking_panel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Booking UI Widget Tests', () {
    testWidgets('HomeScreen renders RouteMap and BookingPanel', (WidgetTester tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: AppTheme.darkTheme,
            home: const HomeScreen(),
          ),
        ),
      );

      // Verify basic widget layout exists
      expect(find.byType(HomeScreen), findsOneWidget);
      expect(find.byType(RouteMap), findsOneWidget);
      expect(find.byType(BookingPanel), findsOneWidget);
      expect(find.text('Mani Cabs'), findsOneWidget);
    });
  });
}
