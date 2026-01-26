
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/properties/property.dart';

class AddPropertyPage extends StatefulWidget {
  final Function(Property) onAddProperty;

  const AddPropertyPage({super.key, required this.onAddProperty});

  @override
  _AddPropertyPageState createState() => _AddPropertyPageState();
}

class _AddPropertyPageState extends State<AddPropertyPage> {
  final _formKey = GlobalKey<FormState>();

  // Form fields
  String _name = '';
  String _address = '';
  String _ownerName = '';
  String _mobileNumber = '';
  String _email = '';
  double _electricityRate = 0.0;
  double _waterCharges = 0.0;
  double _wifiCharges = 0.0;
  int _billGenerationDay = 1;
  int _totalRooms = 0;

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      final newProperty = Property(
        id: DateTime.now().toString(),
        name: _name,
        address: _address,
        ownerName: _ownerName,
        mobileNumber: _mobileNumber,
        email: _email,
        electricityRate: _electricityRate,
        waterCharges: _waterCharges,
        wifiCharges: _wifiCharges,
        billGenerationDay: _billGenerationDay,
        totalRooms: _totalRooms,
        occupiedTenants: 0,
        image: 'assets/images/default_property.png', // Added placeholder image
      );
      widget.onAddProperty(newProperty);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Property', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildTextFormField(label: 'Property Name', onSaved: (value) => _name = value!),
              _buildTextFormField(label: 'Address', onSaved: (value) => _address = value!),
              _buildTextFormField(label: 'Owner Name', onSaved: (value) => _ownerName = value!),
              _buildTextFormField(label: 'Mobile Number', onSaved: (value) => _mobileNumber = value!, keyboardType: TextInputType.phone),
              _buildTextFormField(label: 'Email', onSaved: (value) => _email = value!, keyboardType: TextInputType.emailAddress),
              _buildTextFormField(label: 'Electricity Rate', onSaved: (value) => _electricityRate = double.tryParse(value!) ?? 0.0, keyboardType: TextInputType.number),
              _buildTextFormField(label: 'Water Charges', onSaved: (value) => _waterCharges = double.tryParse(value!) ?? 0.0, keyboardType: TextInputType.number),
              _buildTextFormField(label: 'WiFi Charges', onSaved: (value) => _wifiCharges = double.tryParse(value!) ?? 0.0, keyboardType: TextInputType.number),
              _buildTextFormField(label: 'Bill Generation Day', onSaved: (value) => _billGenerationDay = int.tryParse(value!) ?? 1, keyboardType: TextInputType.number),
              _buildTextFormField(label: 'Total Rooms', onSaved: (value) => _totalRooms = int.tryParse(value!) ?? 0, keyboardType: TextInputType.number),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  backgroundColor: Theme.of(context).primaryColor,
                ),
                child: Text(
                  'Add Property',
                  style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextFormField({
    required String label,
    required FormFieldSetter<String> onSaved,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        decoration: InputDecoration(
          labelText: label,
          labelStyle: GoogleFonts.poppins(),
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
        onSaved: onSaved,
        keyboardType: keyboardType,
        validator: validator ?? (value) => value!.isEmpty ? 'Please enter $label' : null,
      ),
    );
  }
}
