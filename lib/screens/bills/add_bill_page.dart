import 'package:flutter/material.dart';
import 'package:myapp/models/bill.dart';
import 'package:myapp/providers/bill_provider.dart';
import 'package:provider/provider.dart';

class AddBillPage extends StatefulWidget {
  const AddBillPage({super.key});

  @override
  State<AddBillPage> createState() => _AddBillPageState();
}

class _AddBillPageState extends State<AddBillPage> {
  final _formKey = GlobalKey<FormState>();
  final _placeNameController = TextEditingController();
  final _billAmountController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Bill'),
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
                controller: _billAmountController,
                decoration: const InputDecoration(labelText: 'Amount'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an amount';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final newBill = Bill(
                      placeName: _placeNameController.text,
                      billAmount: int.parse(_billAmountController.text),
                    );
                    Provider.of<BillProvider>(context, listen: false)
                        .addBill(newBill);
                    Navigator.pop(context);
                  }
                },
                child: const Text('Add Bill'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
