import 'package:flutter/material.dart';
import 'package:myapp/data/database_helper.dart';
import 'package:myapp/models/room.dart';
import 'package:sqflite/sqflite.dart';

class RoomProvider with ChangeNotifier {
  List<Room> _rooms = [];
  List<Room> get rooms => _rooms;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  final DatabaseHelper _databaseHelper = DatabaseHelper();

  RoomProvider() {
    _loadRooms();
  }

  Future<void> _loadRooms() async {
    final db = await _databaseHelper.database;
    final List<Map<String, dynamic>> maps = await db.query('ROOM_TABLE');
    _rooms = List.generate(maps.length, (i) {
      return Room.fromMap(maps[i]);
    });
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addRoom(Room room) async {
    final db = await _databaseHelper.database;
    await db.insert(
      'ROOM_TABLE',
      room.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    _loadRooms();
  }

  Future<void> updateRoom(Room room) async {
    final db = await _databaseHelper.database;
    await db.update(
      'ROOM_TABLE',
      room.toMap(),
      where: 'ROOM_ID = ?',
      whereArgs: [room.roomId],
    );
    _loadRooms();
  }

  Future<void> deleteRoom(int roomId) async {
    final db = await _databaseHelper.database;
    await db.delete(
      'ROOM_TABLE',
      where: 'ROOM_ID = ?',
      whereArgs: [roomId],
    );
    _loadRooms();
  }
}
