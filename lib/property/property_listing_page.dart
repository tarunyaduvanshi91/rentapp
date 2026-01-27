import 'package:flutter/material.dart';
import 'package:myapp/property/property.dart';
import 'package:myapp/property/property_menu_page.dart';

class PropertyListingPage extends StatelessWidget {
  const PropertyListingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Property> properties = [
      Property(id: '1', name: 'Baagwaan Vihar', address: '44, baagwaan vihar', imageUrl: 'assets/images/shiv_residency.png'),
      Property(id: '2', name: 'Kartarpura Phatak', address: '10/51 farr', imageUrl: 'assets/images/sunrise_apartments.png'),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('RentGet'),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {},
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: properties.length,
                itemBuilder: (context, index) {
                  final property = properties[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8.0),
                    child: ListTile(
                      leading: Image.asset(property.imageUrl, width: 50, height: 50, fit: BoxFit.cover),
                      title: Text(property.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(property.address),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PropertyMenuPage(property: property),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add),
              label: const Text('Add Property'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
