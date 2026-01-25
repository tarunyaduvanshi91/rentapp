import 'package:flutter/material.dart';
import 'package:myapp/tenants/id_proof.dart';
import 'package:myapp/tenants/tenant.dart';

class AddTenantPage extends StatefulWidget {
  final String roomId;
  final Function(Tenant) onAddTenant;

  const AddTenantPage(
      {super.key, required this.roomId, required this.onAddTenant});

  @override
  State<AddTenantPage> createState() => _AddTenantPageState();
}

class _AddTenantPageState extends State<AddTenantPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _mobileController = TextEditingController();
  final _emailController = TextEditingController();
  final _addressController = TextEditingController();
  final _idProofNumberController = TextEditingController();
  final _depositPaidController = TextEditingController();

  IDProofType _selectedIdProofType = IDProofType.aadharCard;
  DateTime _selectedMoveInDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Tenant'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Name'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a name';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _mobileController,
                  decoration: const InputDecoration(labelText: 'Mobile Number'),
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a mobile number';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _emailController,
                  decoration: const InputDecoration(labelText: 'Email'),
                  keyboardType: TextInputType.emailAddress,
                ),
                TextFormField(
                  controller: _addressController,
                  decoration: const InputDecoration(labelText: 'Address'),
                ),
                DropdownButtonFormField<IDProofType>(
                  initialValue: _selectedIdProofType,
                  decoration: const InputDecoration(labelText: 'ID Proof Type'),
                  onChanged: (IDProofType? newValue) {
                    setState(() {
                      _selectedIdProofType = newValue!;
                    });
                  },
                  items: IDProofType.values.map((IDProofType type) {
                    return DropdownMenuItem<IDProofType>(
                      value: type,
                      child: Text(type.toString().split('.').last),
                    );
                  }).toList(),
                ),
                TextFormField(
                  controller: _idProofNumberController,
                  decoration: const InputDecoration(labelText: 'ID Proof Number'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter the ID proof number';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _depositPaidController,
                  decoration: const InputDecoration(labelText: 'Deposit Paid'),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter the deposit amount paid';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    const Text('Move-in Date: '),
                    TextButton(
                      onPressed: () async {
                        final DateTime? picked = await showDatePicker(
                          context: context,
                          initialDate: _selectedMoveInDate,
                          firstDate: DateTime(2000),
                          lastDate: DateTime(2101),
                        );
                        if (picked != null && picked != _selectedMoveInDate) {
                          setState(() {
                            _selectedMoveInDate = picked;
                          });
                        }
                      },
                      child: Text(
                        '${_selectedMoveInDate.toLocal()}'.split(' ')[0],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final newTenant = Tenant(
                        id: DateTime.now().toString(),
                        name: _nameController.text,
                        mobileNumber: _mobileController.text,
                        email: _emailController.text,
                        address: _addressController.text,
                        idProofType: _selectedIdProofType,
                        idProofNumber: _idProofNumberController.text,
                        moveInDate: _selectedMoveInDate,
                        roomId: widget.roomId,
                        depositPaid: double.parse(_depositPaidController.text),
                      );
                      widget.onAddTenant(newTenant);
                      Navigator.pop(context);
                    }
                  },
                  child: const Text('Add Tenant'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
