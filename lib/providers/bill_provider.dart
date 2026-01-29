import 'package:flutter/material.dart';
import 'package:myapp/data/database_helper.dart';
import 'package:myapp/models/bill.dart';
import 'package:sqflite/sqflite.dart';

class BillProvider with ChangeNotifier {
  List<Bill> _bills = [];
  List<Bill> get bills => _bills;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  final DatabaseHelper _databaseHelper = DatabaseHelper();

  BillProvider() {
    _loadBills();
  }

  Future<void> _loadBills() async {
    final db = await _databaseHelper.database;
    final List<Map<String, dynamic>> maps = await db.query('BILL_TABLE');
    _bills = List.generate(maps.length, (i) {
      return Bill.fromMap(maps[i]);
    });
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addBill(Bill bill) async {
    final db = await _databaseHelper.database;
    await db.insert(
      'BILL_TABLE',
      bill.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    _loadBills();
  }

  Future<void> updateBill(Bill bill) async {
    final db = await _databaseHelper.database;
    await db.update(
      'BILL_TABLE',
      bill.toMap(),
      where: 'BILL_ID = ?',
      whereArgs: [bill.billId],
    );
    _loadBills();
  }

  Future<void> deleteBill(int billId) async {
    final db = await _databaseHelper.database;
    await db.delete(
      'BILL_TABLE',
      where: 'BILL_ID = ?',
      whereArgs: [billId],
    );
    _loadBills();
  }
}
