import 'package:flutter/material.dart';
import 'package:myapp/data/database_helper.dart';
import 'package:myapp/models/tenant.dart';
import 'package:sqflite/sqflite.dart';

class TenantProvider with ChangeNotifier {
  List<Tenant> _tenants = [];
  List<Tenant> get tenants => _tenants;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  final DatabaseHelper _databaseHelper = DatabaseHelper();

  TenantProvider() {
    _loadTenants();
  }

  Future<void> _loadTenants() async {
    final db = await _databaseHelper.database;
    final List<Map<String, dynamic>> maps = await db.query('TENANT_TABLE');
    _tenants = List.generate(maps.length, (i) {
      return Tenant.fromMap(maps[i]);
    });
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addTenant(Tenant tenant) async {
    final db = await _databaseHelper.database;
    await db.insert(
      'TENANT_TABLE',
      tenant.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    _loadTenants();
  }

  Future<void> updateTenant(Tenant tenant) async {
    final db = await _databaseHelper.database;
    await db.update(
      'TENANT_TABLE',
      tenant.toMap(),
      where: 'TENANT_ID = ?',
      whereArgs: [tenant.tenantId],
    );
    _loadTenants();
  }

  Future<void> deleteTenant(int tenantId) async {
    final db = await _databaseHelper.database;
    await db.delete(
      'TENANT_TABLE',
      where: 'TENANT_ID = ?',
      whereArgs: [tenantId],
    );
    _loadTenants();
  }
}
