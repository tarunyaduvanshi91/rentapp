import 'package:flutter/material.dart';
import 'package:myapp/properties/add_property_page.dart';
import 'package:myapp/properties/property.dart';
import 'package:myapp/rooms/room_page.dart';
import 'package:myapp/style.dart';

class PropertyListPage extends StatefulWidget {
  const PropertyListPage({super.key});

  @override
  State<PropertyListPage> createState() => _PropertyListPageState();
}

class _PropertyListPageState extends State<PropertyListPage> {
  final List<Property> _properties = [
    const Property(
      id: '1',
      name: 'Baagwaan Vihar',
      address: '44, baagwaan vihar',
      ownerName: 'Vijay Kumar',
      mobileNumber: '9876543210',
      email: 'vijay@email.com',
      electricityRate: 7.5,
      waterCharges: 500,
      wifiCharges: 300,
      billGenerationDay: 1,
    ),
    const Property(
      id: '2',
      name: 'Krishna Vihar',
      address: '12, krishna vihar',
      ownerName: 'Anil Kapoor',
      mobileNumber: '9876543211',
      email: 'anil@email.com',
      electricityRate: 8.0,
      waterCharges: 600,
      wifiCharges: 400,
      billGenerationDay: 5,
    ),
  ];

  void _addProperty(Property property) {
    setState(() {
      _properties.add(property);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Properties', style: kAppBarTitleTextStyle),
        centerTitle: true,
        backgroundColor: kPrimaryColor,
        foregroundColor: Colors.white,
      ),
      body: _properties.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/images/no_properties.png', width: 200),
                  const SizedBox(height: 20),
                  const Text(
                    'No properties yet!',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Click the + button to add your first property.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: _properties.length,
              itemBuilder: (context, index) {
                final property = _properties[index];
                return Card(
                  elevation: 4,
                  margin:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    leading: CircleAvatar(
                      backgroundColor: kPrimaryColor,
                      child: const Icon(Icons.home, color: Colors.white),
                    ),
                    title: Text(property.name, style: kTitleTextStyle),
                    subtitle:
                        Text(property.address, style: kSubtitleTextStyle),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              RoomPage(property: property),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newProperty = await Navigator.push<Property>(
            context,
            MaterialPageRoute(
              builder: (context) => AddPropertyPage(
                onAddProperty: (property) {
                  _addProperty(property);
                },
              ),
            ),
          );
        },
        backgroundColor: kPrimaryColor,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
