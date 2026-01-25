import 'package:flutter/material.dart';
import 'package:myapp/properties/property.dart';
import 'package:myapp/style.dart';

class AddPropertyPage extends StatefulWidget {
  final Function(Property) onAddProperty;

  const AddPropertyPage({super.key, required this.onAddProperty});

  @override
  State<AddPropertyPage> createState() => _AddPropertyPageState();
}

class _AddPropertyPageState extends State<AddPropertyPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _addressController = TextEditingController();
  final _ownerNameController = TextEditingController();
  final _mobileNumberController = TextEditingController();
  final _emailController = TextEditingController();
  final _electricityRateController = TextEditingController();
  final _waterChargesController = TextEditingController();
  final _wifiChargesController = TextEditingController();
  final _billGenerationDayController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Property'),
        backgroundColor: kPrimaryColor,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: kInputDecoration('Property Name'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a property name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _addressController,
                decoration: kInputDecoration('Address'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an address';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _ownerNameController,
                decoration: kInputDecoration('Owner Name'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an owner name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _mobileNumberController,
                decoration: kInputDecoration('Mobile Number'),
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a mobile number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _emailController,
                decoration: kInputDecoration('Email (optional)'),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _electricityRateController,
                decoration: kInputDecoration('Electricity Rate (₹/unit)'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an electricity rate';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _waterChargesController,
                decoration: kInputDecoration('Water Charges (monthly)'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter water charges';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _wifiChargesController,
                decoration: kInputDecoration('WiFi / Other Charges'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter WiFi/other charges';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _billGenerationDayController,
                decoration: kInputDecoration('Bill Generation Day'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a bill generation day';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final newProperty = Property(
                      id: DateTime.now().toString(),
                      name: _nameController.text,
                      address: _addressController.text,
                      ownerName: _ownerNameController.text,
                      mobileNumber: _mobileNumberController.text,
                      email: _emailController.text,
                      electricityRate:
                          double.parse(_electricityRateController.text),
                      waterCharges:
                          double.parse(_waterChargesController.text),
                      wifiCharges:
                          double.parse(_wifiChargesController.text),
                      billGenerationDay:
                          int.parse(_billGenerationDayController.text),
                    );
                    widget.onAddProperty(newProperty);
                    Navigator.pop(context);
                  }
                },
                style: kElevatedButtonStyle,
                child: const Text('Add Property'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
