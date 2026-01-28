// lib/providers/property_provider.dart
import 'package:flutter/material.dart';
import 'package:myapp/property/property.dart'; // Make sure this import path is correct

class PropertyProvider extends ChangeNotifier {
  final List<Property> _properties = [
    Property(
        id: '1',
        name: 'Baagwaan Vihar',
        address: '44, baagwaan vihar',
        imageUrl: 'assets/images/shiv_residency.png',
        rentMode: 'previous',
        ownerName: null, // Added
        mobileNo: null, // Added
        emailId: null, // Added
        website: null), // Added
    Property(
        id: '2',
        name: 'Kartarpura Phatak',
        address: '10/51 farr',
        imageUrl: 'assets/images/sunrise_apartments.png',
        rentMode: 'previous',
        ownerName: null, // Added
        mobileNo: null, // Added
        emailId: null, // Added
        website: null), // Added
  ];

  List<Property> get properties => _properties;

  void addProperty(Property property) {
    _properties.add(property);
    notifyListeners();
  }
}