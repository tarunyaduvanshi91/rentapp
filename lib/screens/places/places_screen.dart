import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/providers/property_provider.dart';
import 'package:myapp/screens/places/add_property_screen.dart';
import 'package:provider/provider.dart';

class PlacesScreen extends StatefulWidget {
  const PlacesScreen({super.key});

  @override
  _PlacesScreenState createState() => _PlacesScreenState();
}

class _PlacesScreenState extends State<PlacesScreen> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();

  @override
  void initState() {
    super.initState();
    //  add this line
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _animateList();
    });
  }

  void _animateList() {
    final propertyProvider =
        Provider.of<PropertyProvider>(context, listen: false);
    for (int i = 0; i < propertyProvider.properties.length; i++) {
      Future.delayed(Duration(milliseconds: 100 * i), () {
        if (_listKey.currentState != null) {
          _listKey.currentState!.insertItem(i);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text('Places', style: GoogleFonts.lato(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.deepPurple,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple.shade800, Colors.purpleAccent.shade400],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Consumer<PropertyProvider>(
          builder: (context, propertyProvider, child) {
            if (propertyProvider.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (propertyProvider.properties.isEmpty) {
              return const Center(
                  child: Text('No properties found.',
                      style: TextStyle(color: Colors.white)));
            }

            return AnimatedList(
              key: _listKey,
              initialItemCount: 0,
              itemBuilder: (context, index, animation) {
                final property = propertyProvider.properties[index];
                return SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(1, 0),
                    end: Offset.zero,
                  ).animate(animation),
                  child: Card(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      leading: const Icon(
                        Icons.location_city,
                        size: 40,
                        color: Colors.deepPurple,
                      ),
                      title: Text(
                        property.placeName ?? '',
                        style: GoogleFonts.lato(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        property.placeAddress ?? '',
                        style: GoogleFonts.lato(),
                      ),
                      trailing: const Icon(Icons.chevron_right,
                          color: Colors.deepPurple),
                      onTap: () {
                        // Navigate to property details screen
                      },
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddPropertyScreen()),
          );
        },
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add),
      ),
    );
  }
}