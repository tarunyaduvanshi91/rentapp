import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/main.dart';
import 'package:myapp/properties/property_list_page.dart';
import 'package:myapp/tenants/tenant_list_page.dart';

import 'mock_asset_bundle.dart';

void main() {
  testWidgets('MainPage initial state and navigation test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      DefaultAssetBundle(
        bundle: MockAssetBundle(),
        child: const MyApp(),
      ),
    );

    // Verify that the initial page is PropertyListPage
    expect(find.byType(PropertyListPage), findsOneWidget);
    expect(find.byType(TenantListPage), findsNothing);

    // Verify that the "Properties" navigation bar item is selected
    expect(
      find.descendant(
        of: find.byType(BottomNavigationBar),
        matching: find.text('Properties'),
      ),
      findsOneWidget,
    );

    // Tap the "Tenants" navigation bar item
    await tester.tap(find.byIcon(Icons.people_alt_outlined));
    await tester.pumpAndSettle();

    // Verify that the page changes to TenantListPage
    expect(find.byType(PropertyListPage), findsNothing);
    expect(find.byType(TenantListPage), findsOneWidget);

    // Verify that the "Tenants" navigation bar item is selected
    expect(
      find.descendant(
        of: find.byType(BottomNavigationBar),
        matching: find.text('Tenants'),
      ),
      findsOneWidget,
    );
  });
}
