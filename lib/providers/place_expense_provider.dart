import 'package:flutter/material.dart';
import 'package:myapp/data/database_helper.dart';
import 'package:myapp/models/place_expense.dart';
import 'package:sqflite/sqflite.dart';

class PlaceExpenseProvider with ChangeNotifier {
  List<PlaceExpense> _placeExpenses = [];
  List<PlaceExpense> get placeExpenses => _placeExpenses;

  final DatabaseHelper _databaseHelper = DatabaseHelper();

  PlaceExpenseProvider() {
    _loadPlaceExpenses();
  }

  Future<void> _loadPlaceExpenses() async {
    final db = await _databaseHelper.database;
    final List<Map<String, dynamic>> maps = await db.query('PLACE_EXPENSE_TABLE');
    _placeExpenses = List.generate(maps.length, (i) {
      return PlaceExpense.fromMap(maps[i]);
    });
    notifyListeners();
  }

  Future<void> addPlaceExpense(PlaceExpense placeExpense) async {
    final db = await _databaseHelper.database;
    await db.insert(
      'PLACE_EXPENSE_TABLE',
      placeExpense.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    _loadPlaceExpenses();
  }

  Future<void> updatePlaceExpense(PlaceExpense placeExpense) async {
    final db = await _databaseHelper.database;
    await db.update(
      'PLACE_EXPENSE_TABLE',
      placeExpense.toMap(),
      where: 'EXPENSE_ID = ?',
      whereArgs: [placeExpense.expenseId],
    );
    _loadPlaceExpenses();
  }

  Future<void> deletePlaceExpense(int expenseId) async {
    final db = await _databaseHelper.database;
    await db.delete(
      'PLACE_EXPENSE_TABLE',
      where: 'EXPENSE_ID = ?',
      whereArgs: [expenseId],
    );
    _loadPlaceExpenses();
  }
}
