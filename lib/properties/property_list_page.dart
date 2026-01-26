
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/main_page.dart';
import 'package:myapp/properties/add_property_page.dart';
import 'package:myapp/properties/property.dart';

class PropertyListPage extends StatefulWidget {
  const PropertyListPage({super.key});

  @override
  State<PropertyListPage> createState() => _PropertyListPageState();
}

class _PropertyListPageState extends State<PropertyListPage> {
  // Dummy Data - Replace with your actual data source
  final List<Property> _properties = [
    Property(
      id: '1',
      name: 'Sunrise Apartments',
      address: 'Mumbai',
      ownerName: 'Vijay Kumar',
      mobileNumber: '9876543210',
      email: 'vijay@email.com',
      electricityRate: 7.5,
      waterCharges: 500,
      wifiCharges: 300,
      billGenerationDay: 1,
      totalRooms: 12,
      occupiedTenants: 10,
      image: 'assets/images/sunrise_apartments.png',
    ),
    Property(
      id: '2',
      name: 'Shiv Residency',
      address: 'Indore',
      ownerName: 'Anil Kapoor',
      mobileNumber: '9876543211',
      email: 'anil@email.com',
      electricityRate: 8.0,
      waterCharges: 600,
      wifiCharges: 400,
      billGenerationDay: 5,
      totalRooms: 8,
      occupiedTenants: 7,
      image: 'assets/images/shiv_residency.png',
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
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Properties',
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: _properties.isEmpty
                    ? _buildEmptyState()
                    : _buildPropertyList(),
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AddPropertyPage(onAddProperty: _addProperty),
                      ),
                    );
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Add Property'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    textStyle: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/images/no_properties.png', width: 200),
          const SizedBox(height: 20),
          Text(
            'No Properties Found',
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Tap the \'+\' button to add your first property.',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPropertyList() {
    return ListView.builder(
      itemCount: _properties.length,
      itemBuilder: (context, index) {
        final property = _properties[index];
        return PropertyCard(property: property);
      },
    );
  }
}

class PropertyCard extends StatelessWidget {
  final Property property;

  const PropertyCard({super.key, required this.property});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MainPage(property: property),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  property.image,
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      property.name,
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      property.address,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
