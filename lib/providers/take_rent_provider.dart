import 'package:flutter/material.dart';
import 'package:myapp/data/database_helper.dart';
import 'package:myapp/models/take_rent.dart';
import 'package:sqflite/sqflite.dart';

class TakeRentProvider with ChangeNotifier {
  List<TakeRent> _takeRents = [];
  List<TakeRent> get takeRents => _takeRents;

  final DatabaseHelper _databaseHelper = DatabaseHelper();

  TakeRentProvider() {
    _loadTakeRents();
  }

  Future<void> _loadTakeRents() async {
    final db = await _databaseHelper.database;
    final List<Map<String, dynamic>> maps = await db.query('TAKE_RENT_TABLE');
    _takeRents = List.generate(maps.length, (i) {
      return TakeRent.fromMap(maps[i]);
    });
    notifyListeners();
  }

  Future<void> addTakeRent(TakeRent takeRent) async {
    final db = await _databaseHelper.database;
    await db.insert(
      'TAKE_RENT_TABLE',
      takeRent.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    _loadTakeRents();
  }

  Future<void> updateTakeRent(TakeRent takeRent) async {
    final db = await _databaseHelper.database;
    await db.update(
      'TAKE_RENT_TABLE',
      takeRent.toMap(),
      where: 'ID = ?',
      whereArgs: [takeRent.id],
    );
    _loadTakeRents();
  }

  Future<void> deleteTakeRent(int id) async {
    final db = await _databaseHelper.database;
    await db.delete(
      'TAKE_RENT_TABLE',
      where: 'ID = ?',
      whereArgs: [id],
    );
    _loadTakeRents();
  }
}
