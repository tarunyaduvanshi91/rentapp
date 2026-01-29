import 'package:flutter/material.dart';
import 'package:myapp/property/property_menu_page.dart';
import 'package:myapp/property/add_property_page.dart'; // Import the new page
import 'package:provider/provider.dart'; // Import provider
import 'package:myapp/providers/property_provider.dart'; // Import PropertyProvider
import 'package:myapp/models/property.dart'; // Import correct Property model

class PropertyListingPage extends StatelessWidget {
  const PropertyListingPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Consume the properties list from PropertyProvider
    final properties = Provider.of<PropertyProvider>(context).properties;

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
                      leading: const Icon(Icons.home, size: 50), // Changed from Image.asset(property.imageUrl)
                      title: Text(property.placeName ?? '', style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(property.placeAddress ?? ''),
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
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AddPropertyPage()),
                );
              },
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