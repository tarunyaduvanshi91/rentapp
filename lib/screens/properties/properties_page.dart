import 'package:flutter/material.dart';
import 'package:myapp/providers/property_provider.dart';
import 'package:myapp/screens/properties/add_property_page.dart';
import 'package:provider/provider.dart';
import 'package:myapp/models/property.dart';

class PropertiesPage extends StatelessWidget {
  const PropertiesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Properties'),
      ),
      body: Consumer<PropertyProvider>(
        builder: (context, provider, child) {
          if (provider.properties.isEmpty) {
            return const Center(
              child: Text('No properties yet. Add one!'),
            );
          }
          return ListView.builder(
            itemCount: provider.properties.length,
            itemBuilder: (context, index) {
              final property = provider.properties[index];
              return ListTile(
                title: Text(property.placeName ?? 'N/A'),
                subtitle: Text(property.placeAddress ?? 'N/A'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    if (property.placeName != null) {
                      provider.deleteProperty(property.placeName!);
                    }
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddPropertyPage()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
