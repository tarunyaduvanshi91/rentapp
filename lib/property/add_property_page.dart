import 'package:flutter/material.dart';
import 'dart:developer' as developer;
import 'package:provider/provider.dart'; // Import provider
import 'package:myapp/property/property.dart'; // Import Property model
import 'package:myapp/providers/property_provider.dart'; // Import PropertyProvider

class AddPropertyPage extends StatefulWidget {
  const AddPropertyPage({super.key});

  @override
  State<AddPropertyPage> createState() => _AddPropertyPageState();
}

class _AddPropertyPageState extends State<AddPropertyPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String? _selectedRentMode = 'Previous Month (Post-Paid Mode)';
  final TextEditingController _placeNameController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _ownerNameController = TextEditingController();
  final TextEditingController _mobileNoController = TextEditingController();
  final TextEditingController _emailIdController = TextEditingController();
  final TextEditingController _websiteController = TextEditingController();

  // Character limits for the suffixText
  static const int _placeNameCharLimit = 25;
  static const int _addressCharLimit = 130;

  @override
  void dispose() {
    _placeNameController.dispose();
    _addressController.dispose();
    _ownerNameController.dispose();
    _mobileNoController.dispose();
    _emailIdController.dispose();
    _websiteController.dispose();
    super.dispose();
  }

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save(); // Not strictly needed for controllers, but good practice

      developer.log('Form Saved!', name: 'AddPropertyPage');
      developer.log('Place Name: ${_placeNameController.text}', name: 'AddPropertyPage');
      developer.log('Address: ${_addressController.text}', name: 'AddPropertyPage');
      developer.log('Selected Rent Mode: $_selectedRentMode', name: 'AddPropertyPage');
      developer.log('Owner Name: ${_ownerNameController.text}', name: 'AddPropertyPage');
      developer.log('Mobile No: ${_mobileNoController.text}', name: 'AddPropertyPage');
      developer.log('Email ID: ${_emailIdController.text}', name: 'AddPropertyPage');
      developer.log('Website: ${_websiteController.text}', name: 'AddPropertyPage');

      // Create a new Property object
      final newProperty = Property(
        id: DateTime.now().millisecondsSinceEpoch.toString(), // Simple unique ID
        name: _placeNameController.text,
        address: _addressController.text,
        // You might want to add logic here to select a default image or allow user to choose
        imageUrl: 'assets/images/house_icon.png', // Placeholder
        rentMode: _selectedRentMode!, // Added rentMode
        ownerName: _ownerNameController.text,
        mobileNo: _mobileNoController.text,
        emailId: _emailIdController.text,
        website: _websiteController.text,
      );

      // Add the new property to the PropertyProvider
      Provider.of<PropertyProvider>(context, listen: false).addProperty(newProperty);

      // Pop the page after saving
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          title: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Add A Place',
                style: TextStyle(fontSize: 20),
              ),
              Text(
                'Property',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.save),
              onPressed: _saveForm, // Call the _saveForm method
            ),
          ],
          bottom: TabBar(
            labelColor: Theme.of(context).colorScheme.primary,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Theme.of(context).colorScheme.primary,
            tabs: const [
              Tab(text: 'Place Info'),
              Tab(text: 'Rent Receipt'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Form(
              key: _formKey, // Assign the form key
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    // Place Details Section
                    Card(
                      margin: const EdgeInsets.symmetric(vertical: 8.0),
                      child: ExpansionTile(
                        initiallyExpanded: true,
                        title: Text(
                          'Place Details *',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Select Icon & Type
                                const Text('Select Icon & Type'),
                                const SizedBox(height: 8.0),
                                Card(
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                    side: const BorderSide(color: Colors.grey),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(12.0),
                                    child: Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(8.0),
                                          decoration: BoxDecoration(
                                            border: Border.all(color: Colors.grey),
                                            borderRadius: BorderRadius.circular(8.0),
                                          ),
                                          child: Image.asset(
                                            'assets/images/house_icon.png',
                                            height: 40,
                                            width: 40,
                                          ),
                                        ),
                                        const SizedBox(width: 16.0),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'House',
                                              style: Theme.of(context).textTheme.titleMedium,
                                            ),
                                            Text(
                                              '1',
                                              style: Theme.of(context).textTheme.bodySmall,
                                            ),
                                          ],
                                        ),
                                        const Spacer(),
                                        const Icon(Icons.arrow_forward),
                                        const Icon(Icons.arrow_drop_down),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16.0),

                                // Place Name
                                TextFormField(
                                  controller: _placeNameController,
                                  onChanged: (text) {
                                    setState(() {}); // Rebuild to update suffixText
                                  },
                                  decoration: InputDecoration(
                                    labelText: 'Place Name *',
                                    hintText: 'Enter A Unique Place Name',
                                    border: const OutlineInputBorder(),
                                    suffixText: '${_placeNameController.text.length}/$_placeNameCharLimit',
                                  ),
                                  maxLength: _placeNameCharLimit, // Adjusted maxLength
                                  buildCounter: (BuildContext context, { int? currentLength, int? maxLength, bool? isFocused }) => null, // Hide default counter
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter a place name';
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 16.0),

                                // Address
                                TextFormField(
                                  controller: _addressController,
                                  onChanged: (text) {
                                    setState(() {}); // Rebuild to update suffixText
                                  },
                                  decoration: InputDecoration(
                                    labelText: 'Address',
                                    hintText: 'Enter Address',
                                    border: const OutlineInputBorder(),
                                    prefixIcon: Icon(Icons.location_on, color: Theme.of(context).colorScheme.primary),
                                    suffixText: '${_addressController.text.length}/$_addressCharLimit',
                                  ),
                                  maxLength: _addressCharLimit, // Adjusted maxLength
                                  buildCounter: (BuildContext context, { int? currentLength, int? maxLength, bool? isFocused }) => null, // Hide default counter
                                ),
                                const SizedBox(height: 16.0),

                                // Take Rent Of
                                Row(
                                  children: [
                                    Text(
                                      'Take Rent Of *',
                                      style: Theme.of(context).textTheme.titleMedium,
                                    ),
                                    IconButton(
                                      icon: Icon(Icons.info_outline, color: Theme.of(context).colorScheme.primary),
                                      onPressed: () {
                                        // Show info dialog
                                      },
                                    ),
                                  ],
                                ),
                                RadioListTile<String>(
                                  title: const Text('Previous Month (Post-Paid Mode)'),
                                  value: 'Previous Month (Post-Paid Mode)',
                                  groupValue: _selectedRentMode,
                                  onChanged: (String? value) {
                                    setState(() {
                                      _selectedRentMode = value;
                                    });
                                  },
                                  activeColor: Theme.of(context).colorScheme.primary,
                                ),
                                RadioListTile<String>(
                                  title: const Text('Current Month (Pre-Paid Mode)'),
                                  value: 'Current Month (Pre-Paid Mode)',
                                  groupValue: _selectedRentMode,
                                  onChanged: (String? value) {
                                    setState(() {
                                      _selectedRentMode = value;
                                    });
                                  },
                                  activeColor: Theme.of(context).colorScheme.primary,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16.0),

                    // Owner Details Section
                    Card(
                      margin: const EdgeInsets.symmetric(vertical: 8.0),
                      child: ExpansionTile(
                        initiallyExpanded: true,
                        title: Text(
                          'Owner Details',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: TextFormField(
                                        controller: _ownerNameController,
                                        decoration: const InputDecoration(
                                          labelText: 'Owner Name',
                                          border: OutlineInputBorder(),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16.0),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          TextFormField(
                                            controller: _mobileNoController,
                                            keyboardType: TextInputType.phone,
                                            decoration: const InputDecoration(
                                              labelText: 'Mobile No',
                                              border: OutlineInputBorder(),
                                            ),
                                          ),
                                          const Text(
                                            'You can Add 2 No\'s',
                                            style: TextStyle(fontSize: 12, color: Colors.grey),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16.0),
                                Row(
                                  children: [
                                    Expanded(
                                      child: TextFormField(
                                        controller: _emailIdController,
                                        keyboardType: TextInputType.emailAddress,
                                        decoration: const InputDecoration(
                                          labelText: 'Email ID',
                                          border: OutlineInputBorder(),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16.0),
                                    Expanded(
                                      child: TextFormField(
                                        controller: _websiteController,
                                        keyboardType: TextInputType.url,
                                        decoration: const InputDecoration(
                                          labelText: 'Website',
                                          border: OutlineInputBorder(),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Center(child: Text('Rent Receipt Content')),
          ],
        ),
      ),
    );
  }
}