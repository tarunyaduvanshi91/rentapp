import 'package:flutter/material.dart';
import 'package:myapp/rooms/room.dart';

class RoomPage extends StatelessWidget {
  const RoomPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Room> rooms = [
      Room(id: '1', name: 'Room 101', type: 'Single', rent: 500, tenant: null),
      Room(id: '2', name: 'Room 102', type: 'Double', rent: 800, tenant: null),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Rooms'),
      ),
      body: ListView.builder(
        itemCount: rooms.length,
        itemBuilder: (context, index) {
          final room = rooms[index];
          return ListTile(
            title: Text(room.name),
            subtitle: Text(room.type),
            trailing: Text('\$${room.rent}'),
          );
        },
      ),
    );
  }
}
