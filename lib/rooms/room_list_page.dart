import 'package:flutter/material.dart';
import 'package:myapp/providers/room_provider.dart';
import 'package:myapp/rooms/add_edit_room_page.dart';
import 'package:provider/provider.dart';

class RoomListPage extends StatelessWidget {
  final String placeId; // Add this field
  const RoomListPage({super.key, required this.placeId}); // Update the constructor

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rooms'),
      ),
      body: Consumer<RoomProvider>(
        builder: (context, roomProvider, child) {
          // Filter rooms by placeId if you have a method for that in RoomProvider
          // For now, it will show all rooms regardless of placeId until filtering is implemented
          if (roomProvider.rooms.isEmpty) {
            return const Center(child: Text('No rooms added yet.'));
          }
          return ListView.builder(
            itemCount: roomProvider.rooms.length,
            itemBuilder: (context, index) {
              final room = roomProvider.rooms[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  title: Text(room.name),
                  // Removed room.roomType, it is not part of the simplified Room model.
                  // For now, no subtitle is displayed here.
                  trailing: Text('₹${room.rent}'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AddEditRoomPage(room: room, placeId: placeId), // Pass placeId here
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddEditRoomPage(placeId: placeId), // Pass placeId here
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}