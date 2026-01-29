import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/main.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  // Initialize FFI for sqflite for testing purposes.
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  testWidgets('DashboardScreen builds correctly and finds title', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Wait for all asynchronous operations to complete.
    await tester.pumpAndSettle();

    // Verify that the main title text is present.
    expect(find.text('.. RentGet ..'), findsOneWidget);
  });
}
