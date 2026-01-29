import 'package:flutter/material.dart';
import 'package:myapp/models/room.dart';

class RoomDetailPage extends StatelessWidget {
  final Room room;

  const RoomDetailPage({super.key, required this.room});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(room.roomNo ?? 'Room Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDetailRow('Room Number:', room.roomNo ?? 'N/A'),
            _buildDetailRow('Rent:', '₹${room.roomRent ?? 0}'),
            _buildDetailRow('Type:', room.roomType ?? 'N/A'),
            _buildDetailRow('Floor:', room.roomFloor ?? 'N/A'),
            _buildDetailRow('Size:', room.roomSize ?? 'N/A'),
            _buildDetailRow('Furnishing:', room.roomFurnishingType ?? 'N/A'),
            _buildDetailRow('Facilities:', room.roomFacilities ?? 'N/A'),
            _buildDetailRow('Last Meter Reading:', '${room.reading ?? 0}'),
            _buildDetailRow('Per Unit Cost:', '₹${room.perUnitCostOfSingleRoom ?? 0}'),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          Text(value, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
