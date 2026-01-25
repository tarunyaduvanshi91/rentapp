import 'package:flutter/material.dart';
import 'package:myapp/properties/property.dart';
import 'package:myapp/rooms/room_list_page.dart';
import 'package:myapp/style.dart';

class PropertyListPage extends StatelessWidget {
  const PropertyListPage({super.key});

  final List<Property> properties = const [
    Property(id: '1', name: 'Baagwaan Vihar', address: '44, baagwaan vihar'),
    Property(id: '2', name: 'Krishna Vihar', address: '12, krishna vihar'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Properties', style: kAppBarTitleTextStyle),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: properties.length,
        itemBuilder: (context, index) {
          final property = properties[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              title: Text(property.name, style: kTitleTextStyle),
              subtitle: Text(property.address, style: kSubtitleTextStyle),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => RoomListPage(property: property),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Add new property
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
