import 'package:flutter/material.dart';
import 'package:myapp/data/database_helper.dart';
import 'package:myapp/models/app_settings.dart';
import 'package:sqflite/sqflite.dart';

class AppSettingsProvider with ChangeNotifier {
  List<AppSettings> _appSettings = [];
  List<AppSettings> get appSettings => _appSettings;

  final DatabaseHelper _databaseHelper = DatabaseHelper();

  AppSettingsProvider() {
    _loadAppSettings();
  }

  Future<void> _loadAppSettings() async {
    final db = await _databaseHelper.database;
    final List<Map<String, dynamic>> maps = await db.query('APP_SETTINGS_TABLE');
    _appSettings = List.generate(maps.length, (i) {
      return AppSettings.fromMap(maps[i]);
    });
    notifyListeners();
  }

  Future<void> addAppSetting(AppSettings appSetting) async {
    final db = await _databaseHelper.database;
    await db.insert(
      'APP_SETTINGS_TABLE',
      appSetting.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    _loadAppSettings();
  }

  Future<void> updateAppSetting(AppSettings appSetting) async {
    final db = await _databaseHelper.database;
    await db.update(
      'APP_SETTINGS_TABLE',
      appSetting.toMap(),
      where: 'APP_SETTINGS_TABLE_KEY = ?',
      whereArgs: [appSetting.appSettingsTableKey],
    );
    _loadAppSettings();
  }

  Future<void> deleteAppSetting(String key) async {
    final db = await _databaseHelper.database;
    await db.delete(
      'APP_SETTINGS_TABLE',
      where: 'APP_SETTINGS_TABLE_KEY = ?',
      whereArgs: [key],
    );
    _loadAppSettings();
  }
}
