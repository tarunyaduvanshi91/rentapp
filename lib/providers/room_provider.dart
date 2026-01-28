import 'package:flutter/material.dart';
import 'package:myapp/rooms/room.dart';
import 'package:myapp/database/database_helper.dart'; // Import database_helper.dart

class RoomProvider with ChangeNotifier {
  List<Room> _rooms = []; // Initialize as an empty list

  RoomProvider() {
    _loadRooms(); // Load rooms when the provider is created
  }

  List<Room> get rooms => _rooms;

  Future<void> _loadRooms() async {
    final db = DatabaseHelper.instance;
    final roomMaps = await db.getRooms(); // Fetch rooms from the database
    _rooms = roomMaps.map((map) => Room.fromDatabaseMap(map)).toList();
    notifyListeners();
  }

  Future<void> addRoom(Room room) async {
    final db = DatabaseHelper.instance;
    await db.insertRoom(room.toDatabaseMap()); // Insert room into the database
    await _loadRooms(); // Reload rooms after adding
  }

  // Remove the updateRoom method for now as it's not directly integrated with DB yet
  // void updateRoom(Room room) {
  //   final index = _rooms.indexWhere((r) => r.id == room.id);
  //   if (index != -1) {
  //     _rooms[index] = room;
  //     notifyListeners();
  //   }
  // }
}