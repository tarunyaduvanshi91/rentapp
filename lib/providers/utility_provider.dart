import 'package:flutter/material.dart';
import 'package:myapp/data/database_helper.dart';
import 'package:myapp/models/utility.dart';
import 'package:sqflite/sqflite.dart';

class UtilityProvider with ChangeNotifier {
  List<Utility> _utilities = [];
  List<Utility> get utilities => _utilities;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  final DatabaseHelper _databaseHelper = DatabaseHelper();

  UtilityProvider() {
    _loadUtilities();
  }

  Future<void> _loadUtilities() async {
    final db = await _databaseHelper.database;
    final List<Map<String, dynamic>> maps = await db.query('UTILITY_TABLE');
    _utilities = List.generate(maps.length, (i) {
      return Utility.fromMap(maps[i]);
    });
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addUtility(Utility utility) async {
    final db = await _databaseHelper.database;
    await db.insert(
      'UTILITY_TABLE',
      utility.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    _loadUtilities();
  }

  Future<void> updateUtility(Utility utility) async {
    final db = await _databaseHelper.database;
    await db.update(
      'UTILITY_TABLE',
      utility.toMap(),
      where: 'UTILITY_ID = ?',
      whereArgs: [utility.utilityId],
    );
    _loadUtilities();
  }

  Future<void> deleteUtility(int utilityId) async {
    final db = await _databaseHelper.database;
    await db.delete(
      'UTILITY_TABLE',
      where: 'UTILITY_ID = ?',
      whereArgs: [utilityId],
    );
    _loadUtilities();
  }
}
