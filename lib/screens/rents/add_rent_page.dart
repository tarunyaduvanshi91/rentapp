import 'package:flutter/material.dart';
import 'package:myapp/models/rent.dart';
import 'package:myapp/providers/rent_provider.dart';
import 'package:provider/provider.dart';

class AddRentPage extends StatefulWidget {
  const AddRentPage({super.key});

  @override
  State<AddRentPage> createState() => _AddRentPageState();
}

class _AddRentPageState extends State<AddRentPage> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _roomIdController = TextEditingController();
  final _tenantIdController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Rent'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: <Widget>[
              TextFormField(
                controller: _amountController,
                decoration: const InputDecoration(labelText: 'Amount'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an amount';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _roomIdController,
                decoration: const InputDecoration(labelText: 'Room ID'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a room ID';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _tenantIdController,
                decoration: const InputDecoration(labelText: 'Tenant ID'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a tenant ID';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final newRent = Rent(
                      id: DateTime.now().toString(),
                      amount: double.parse(_amountController.text),
                      date: DateTime.now(),
                      roomId: _roomIdController.text,
                      tenantId: _tenantIdController.text,
                    );
                    Provider.of<RentProvider>(context, listen: false)
                        .addRent(newRent);
                    Navigator.pop(context);
                  }
                },
                child: const Text('Add Rent'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
