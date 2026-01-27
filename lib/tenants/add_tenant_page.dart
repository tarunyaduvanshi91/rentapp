import 'package:flutter/material.dart';
import 'package:myapp/tenants/tenant.dart';

class AddTenantPage extends StatefulWidget {
  final Function(Tenant) onAdd;

  const AddTenantPage({super.key, required this.onAdd});

  @override
  AddTenantPageState createState() => AddTenantPageState();
}

class AddTenantPageState extends State<AddTenantPage> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  String _phoneNumber = '';
  String _email = '';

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
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a name';
                  }
                  return null;
                },
                onSaved: (value) {
                  _name = value!;
                },
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Phone Number'),
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a phone number';
                  }
                  return null;
                },
                onSaved: (value) {
                  _phoneNumber = value!;
                },
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || !value.contains('@')) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
                onSaved: (value) {
                  _email = value!;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    final newTenant = Tenant(
                      id: DateTime.now().toString(),
                      name: _name,
                      phoneNumber: _phoneNumber,
                      email: _email,
                      idProof: [],
                    );
                    widget.onAdd(newTenant);
                    Navigator.pop(context);
                  }
                },
                child: const Text('Add Tenant'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
