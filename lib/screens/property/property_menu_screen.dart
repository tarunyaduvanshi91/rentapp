import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PropertyMenuScreen extends StatelessWidget {
  final String propertyName;
  final String propertyAddress;

  const PropertyMenuScreen(
      {super.key, required this.propertyName, required this.propertyAddress});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(propertyName, style: const TextStyle(fontSize: 18)),
            Text(propertyAddress, style: const TextStyle(fontSize: 14, color: Colors.white70)),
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
            _buildMenuItem(
              context,
              'TAKE RENT',
              'https://www.svgrepo.com/show/521639/money-cash.svg',
              () {},
            ),
            _buildMenuItem(
              context,
              'ROOMS',
              'https://www.svgrepo.com/show/522514/sofa.svg',
              () {},
            ),
            _buildMenuItem(
              context,
              'NOTIFICATIONS',
              'https://www.svgrepo.com/show/521845/bell.svg',
              () {},
            ),
            _buildMenuItem(
              context,
              'UPDATE PLACE',
              'https://www.svgrepo.com/show/522036/refresh-cw.svg',
              () {},
            ),
            _buildMenuItem(
              context,
              'PLACE LOGS',
              'https://www.svgrepo.com/show/522332/clipboard.svg',
              () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(
      BuildContext context, String title, String iconUrl, VoidCallback onTap) {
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
              SvgPicture.network(
                iconUrl,
                width: 60,
                height: 60,
                colorFilter: const ColorFilter.mode(Colors.deepPurple, BlendMode.srcIn),
              ),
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
