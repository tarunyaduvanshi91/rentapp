import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/models/property.dart';
import 'package:myapp/providers/property_provider.dart';

class AddPropertyPage extends StatefulWidget {
  const AddPropertyPage({super.key});

  @override
  State<AddPropertyPage> createState() => _AddPropertyPageState();
}

class _AddPropertyPageState extends State<AddPropertyPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _placeNameController = TextEditingController();
  final TextEditingController _placeAddressController = TextEditingController();

  @override
  void dispose() {
    _placeNameController.dispose();
    _placeAddressController.dispose();
    super.dispose();
  }

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      final newProperty = Property(
        placeName: _placeNameController.text,
        placeAddress: _placeAddressController.text,
      );

      Provider.of<PropertyProvider>(context, listen: false).addProperty(newProperty);

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Property'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _saveForm,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: <Widget>[
              TextFormField(
                controller: _placeNameController,
                decoration: const InputDecoration(labelText: 'Place Name'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a place name';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _placeAddressController,
                decoration: const InputDecoration(labelText: 'Place Address'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an address';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
