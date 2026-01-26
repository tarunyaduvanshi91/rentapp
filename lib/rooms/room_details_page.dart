import 'package:flutter/material.dart';
import 'package:myapp/rooms/room.dart';

class RoomDetailsPage extends StatelessWidget {
  final Room room;

  const RoomDetailsPage({super.key, required this.room});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(room.name),
      ),
      body: const Center(
        child: Text('Room Details Page'),
      ),
    );
  }
}
