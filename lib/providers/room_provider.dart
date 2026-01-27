import 'package:flutter/material.dart';
import 'package:myapp/rooms/room.dart';

class RoomProvider with ChangeNotifier {
  final List<Room> _rooms = [
    Room(id: '1', name: 'Room 101', rent: 500, roomType: 'Single'),
    Room(id: '2', name: 'Room 102', rent: 800, roomType: 'Double'),
  ];

  List<Room> get rooms => _rooms;

  void addRoom(Room room) {
    final newRoom = room.copyWith(id: DateTime.now().toString());
    _rooms.add(newRoom);
    notifyListeners();
  }

  void updateRoom(Room room) {
    final index = _rooms.indexWhere((r) => r.id == room.id);
    if (index != -1) {
      _rooms[index] = room;
      notifyListeners();
    }
  }
}
