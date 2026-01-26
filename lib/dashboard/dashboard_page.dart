import 'package:flutter/material.dart';
import 'package:myapp/rooms/room.dart';

class DashboardPage extends StatelessWidget {
  final List<Room> rooms;

  const DashboardPage({super.key, this.rooms = const []});

  @override
  Widget build(BuildContext context) {
    final totalRooms = rooms.length;
    final occupiedRooms = rooms.where((room) => room.tenant != null).length;
    final availableRooms = totalRooms - occupiedRooms;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            const _DashboardCard(
              title: 'Total Properties',
              value: '1', // Hardcoded for now
              icon: Icons.business,
              color: Colors.blue,
            ),
            _DashboardCard(
              title: 'Total Rooms',
              value: totalRooms.toString(),
              icon: Icons.room,
              color: Colors.green,
            ),
            _DashboardCard(
              title: 'Available Rooms',
              value: availableRooms.toString(),
              icon: Icons.event_available,
              color: Colors.orange,
            ),
            _DashboardCard(
              title: 'Occupied Rooms',
              value: occupiedRooms.toString(),
              icon: Icons.person,
              color: Colors.red,
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _DashboardCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: color),
            const SizedBox(height: 16),
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
