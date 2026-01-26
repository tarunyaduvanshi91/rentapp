
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/rooms/room_list_page.dart';

class RoomDetailPage extends StatelessWidget {
  final Room room;

  const RoomDetailPage({super.key, required this.room});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(room.name, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Room Type: ${_getRoomTypeString(room.type)}', style: GoogleFonts.poppins(fontSize: 18)),
            const SizedBox(height: 10),
            Text('Rent: ₹${room.rent.toStringAsFixed(0)} / month', style: GoogleFonts.poppins(fontSize: 18)),
            const SizedBox(height: 10),
            Text('Tenant: ${room.tenantName ?? 'Vacant'}', style: GoogleFonts.poppins(fontSize: 18)),
          ],
        ),
      ),
    );
  }

  String _getRoomTypeString(RoomType type) {
    switch (type) {
      case RoomType.Single:
        return 'Single';
      case RoomType.Double:
        return 'Double';
      case RoomType.Triple:
        return 'Triple';
    }
  }
}
