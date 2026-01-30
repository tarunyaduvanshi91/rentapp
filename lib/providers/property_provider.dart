import 'package:flutter/material.dart';
import 'package:myapp/models/property.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PropertyProvider with ChangeNotifier {
  List<Property> _properties = [];
  List<Property> get properties => _properties;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  PropertyProvider() {
    loadProperties();
  }

  Future<void> loadProperties() async {
    try {
      final snapshot = await _firestore.collection('properties').get();
      _properties = snapshot.docs
          .map((doc) => Property.fromMap(doc.data()))
          .toList();
    } catch (e) {
      _properties = [];
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addProperty(Property property) async {
    try {
      await _firestore.collection('properties').add(property.toMap());
      loadProperties();
    } catch (e) {
      // Handle error
    }
  }

  Future<void> updateProperty(Property property) async {
    // For simplicity, reload all
    loadProperties();
  }

  Future<void> deleteProperty(String placeName) async {
    try {
      final snapshot = await _firestore
          .collection('properties')
          .where('PLACE_NAME', isEqualTo: placeName)
          .get();
      for (var doc in snapshot.docs) {
        await doc.reference.delete();
      }
      loadProperties();
    } catch (e) {
      // Handle error
    }
  }
}
