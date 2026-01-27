import 'package:flutter/material.dart';
import 'package:myapp/rooms/room.dart';

class RoomDetailPage extends StatelessWidget {
  final Room room;

  const RoomDetailPage({super.key, required this.room});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(room.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Type: ${room.type}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text('Rent: \$${room.rent}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text(
              'Tenant: ${room.tenant?.name ?? 'Not Occupied'}',
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
