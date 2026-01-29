import 'package:flutter/material.dart';
import 'package:myapp/data/database_helper.dart';
import 'package:myapp/models/extra.dart';
import 'package:sqflite/sqflite.dart';

class ExtraProvider with ChangeNotifier {
  List<Extra> _extras = [];
  List<Extra> get extras => _extras;

  final DatabaseHelper _databaseHelper = DatabaseHelper();

  ExtraProvider() {
    _loadExtras();
  }

  Future<void> _loadExtras() async {
    final db = await _databaseHelper.database;
    final List<Map<String, dynamic>> maps = await db.query('EXTRA_TABLE');
    _extras = List.generate(maps.length, (i) {
      return Extra.fromMap(maps[i]);
    });
    notifyListeners();
  }

  Future<void> addExtra(Extra extra) async {
    final db = await _databaseHelper.database;
    await db.insert(
      'EXTRA_TABLE',
      extra.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    _loadExtras();
  }

  Future<void> updateExtra(Extra extra) async {
    final db = await _databaseHelper.database;
    await db.update(
      'EXTRA_TABLE',
      extra.toMap(),
      where: 'EXTRA_TABLE_ID = ?',
      whereArgs: [extra.extraTableId],
    );
    _loadExtras();
  }

  Future<void> deleteExtra(int extraId) async {
    final db = await _databaseHelper.database;
    await db.delete(
      'EXTRA_TABLE',
      where: 'EXTRA_TABLE_ID = ?',
      whereArgs: [extraId],
    );
    _loadExtras();
  }
}
