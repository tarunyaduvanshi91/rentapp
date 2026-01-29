import 'package:flutter/material.dart';
import 'package:myapp/models/property.dart';
import 'package:myapp/rent/take_rent_room_list_page.dart';
import 'package:myapp/rooms/room_list_page.dart';

class PropertyMenuPage extends StatelessWidget {
  final Property property;

  const PropertyMenuPage({super.key, required this.property});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(property.placeName ?? ''),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _buildMenuCard(context, 'TAKE RENT', Icons.money, () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TakeRentRoomListPage(),
                ),
              );
            }),
            _buildMenuCard(context, 'ROOMS', Icons.room, () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => RoomListPage(placeId: property.placeTimestamp!),
                ),
              );
            }),
            _buildMenuCard(context, 'NOTIFICATIONS', Icons.notifications, () {}),
            _buildMenuCard(context, 'UPDATE PLACE', Icons.update, () {}),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard(
      BuildContext context, String title, IconData icon, VoidCallback onTap) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: Theme.of(context).primaryColor),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}