import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/home_page.dart';
import 'package:myapp/main.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqflite_common/sqlite_api.dart';

import 'mock_asset_bundle.dart';

void main() {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;
  testWidgets('HomePage builds correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      MaterialApp(
        home: DefaultAssetBundle(
          bundle: MockAssetBundle(),
          child: const MyApp(),
        ),
      ),
    );

    // Verify that HomePage is present
    expect(find.byType(HomePage), findsOneWidget);
  });
}