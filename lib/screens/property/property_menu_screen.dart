import 'package:flutter/material.dart';

class PropertyMenuScreen extends StatelessWidget {
  final String propertyName;
  final String propertyAddress;

  const PropertyMenuScreen({
    super.key,
    required this.propertyName,
    required this.propertyAddress,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(propertyName, style: const TextStyle(fontSize: 18)),
            Text(
              propertyAddress,
              style: const TextStyle(fontSize: 14, color: Colors.white70),
            ),
          ],
        ),
        backgroundColor: Colors.deepPurple,
      ),
      body: Container(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _buildMenuItem(context, 'TAKE RENT', Icons.attach_money, () {}),
            _buildMenuItem(context, 'ROOMS', Icons.bed, () {}),
            _buildMenuItem(
              context,
              'NOTIFICATIONS',
              Icons.notifications,
              () {},
            ),
            _buildMenuItem(context, 'UPDATE PLACE', Icons.update, () {}),
            _buildMenuItem(context, 'PLACE LOGS', Icons.history, () {}),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 60, color: Colors.deepPurple),
              const SizedBox(height: 16),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
