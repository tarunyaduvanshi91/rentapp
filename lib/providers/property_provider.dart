// lib/providers/property_provider.dart
import 'package:flutter/material.dart';
import 'package:myapp/property/property.dart'; // Make sure this import path is correct
import 'package:myapp/database/database_helper.dart'; // Import DatabaseHelper

class PropertyProvider extends ChangeNotifier {
  List<Property> _properties = [];

  PropertyProvider() {
    _loadProperties();
  }

  List<Property> get properties => _properties;

  Future<void> _loadProperties() async {
    final List<Map<String, dynamic>> placeMaps = await DatabaseHelper.instance.getPlaces();
    _properties = placeMaps.map((map) => Property.fromDatabaseMap(map)).toList();
    notifyListeners();
  }

  Future<void> addProperty(Property property) async {
    await DatabaseHelper.instance.insertPlace(property.toDatabaseMap());
    await _loadProperties(); // Refresh the list after adding
  }
}