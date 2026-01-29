import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/models/property.dart';
import 'package:myapp/providers/property_provider.dart';
import 'package:myapp/screens/dashboard/dashboard_screen_new.dart';
import 'package:provider/provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

// A fake implementation of PropertyProvider for testing purposes.
class FakePropertyProvider extends ChangeNotifier implements PropertyProvider {
  bool _isLoading = false;
  List<Property> _properties = [];

  @override
  bool get isLoading => _isLoading;

  @override
  List<Property> get properties => _properties;

  // Method to manually set the loading state and notify listeners.
  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  // Method to manually set the properties and notify listeners.
  void setProperties(List<Property> properties) {
    _properties = properties;
    notifyListeners();
  }
  
  @override
  Future<void> loadProperties() async {}

  // Unimplemented methods from the interface that are not needed for this test.
  @override
  Future<void> addProperty(Property property) async {}

  @override
  Future<void> deleteProperty(String placeName) async {}

  @override
  Future<void> updateProperty(Property property) async {}
  
  @override
  get hasListeners => super.hasListeners;
}

void main() {
  // Initialize FFI for sqflite for testing purposes.
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  late FakePropertyProvider fakePropertyProvider;

  setUp(() {
    fakePropertyProvider = FakePropertyProvider();
  });

  testWidgets('DashboardScreen shows loading indicator and then content', (WidgetTester tester) async {
    // Set the initial state to loading.
    fakePropertyProvider.setLoading(true);

    // Build the widget with the fake provider.
    await tester.pumpWidget(
      ChangeNotifierProvider<PropertyProvider>.value(
        value: fakePropertyProvider,
        child: const MaterialApp(
          home: DashboardScreenNew(),
        ),
      ),
    );

    // Verify that the loading indicator is shown.
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Simulate the provider finishing loading with no data.
    fakePropertyProvider.setLoading(false);
    fakePropertyProvider.setProperties([]);

    // Rebuild the widget to reflect the new state.
    await tester.pump();

    // Verify that the loading indicator is gone.
    expect(find.byType(CircularProgressIndicator), findsNothing);

    // Verify that the "No properties found" text is shown.
    expect(find.text('No properties found.'), findsOneWidget);
  });
}
