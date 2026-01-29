import 'package:flutter/material.dart';
import 'package:myapp/data/database_helper.dart';
import 'package:myapp/models/property.dart';
import 'package:sqflite/sqflite.dart';

class PropertyProvider with ChangeNotifier {
  List<Property> _properties = [];
  List<Property> get properties => _properties;

  final DatabaseHelper _databaseHelper = DatabaseHelper();

  PropertyProvider() {
    _loadProperties();
  }

  Future<void> _loadProperties() async {
    final db = await _databaseHelper.database;
    final List<Map<String, dynamic>> maps = await db.query('PLACE_TABLE');
    _properties = List.generate(maps.length, (i) {
      return Property.fromMap(maps[i]);
    });
    notifyListeners();
  }

  Future<void> addProperty(Property property) async {
    final db = await _databaseHelper.database;
    await db.insert(
      'PLACE_TABLE',
      property.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    _loadProperties();
  }

  Future<void> updateProperty(Property property) async {
    final db = await _databaseHelper.database;
    await db.update(
      'PLACE_TABLE',
      property.toMap(),
      where: 'PLACE_NAME = ?',
      whereArgs: [property.placeName],
    );
    _loadProperties();
  }

  Future<void> deleteProperty(String placeName) async {
    final db = await _databaseHelper.database;
    await db.delete(
      'PLACE_TABLE',
      where: 'PLACE_NAME = ?',
      whereArgs: [placeName],
    );
    _loadProperties();
  }
}
