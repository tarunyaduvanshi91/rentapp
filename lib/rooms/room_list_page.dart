import 'package:flutter/material.dart';
import 'package:myapp/providers/room_provider.dart';
import 'package:myapp/rooms/add_edit_room_page.dart';
import 'package:provider/provider.dart';

class RoomListPage extends StatelessWidget {
  const RoomListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rooms'),
      ),
      body: Consumer<RoomProvider>(
        builder: (context, roomProvider, child) {
          return ListView.builder(
            itemCount: roomProvider.rooms.length,
            itemBuilder: (context, index) {
              final room = roomProvider.rooms[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  title: Text(room.name),
                  subtitle: Text(room.roomType ?? ''),
                  trailing: Text('₹${room.rent}'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AddEditRoomPage(room: room),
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
              builder: (context) => const AddEditRoomPage(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
