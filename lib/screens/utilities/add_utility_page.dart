import 'package:flutter/material.dart';
import 'package:myapp/models/utility.dart';
import 'package:myapp/providers/utility_provider.dart';
import 'package:provider/provider.dart';

class AddUtilityPage extends StatefulWidget {
  const AddUtilityPage({super.key});

  @override
  State<AddUtilityPage> createState() => _AddUtilityPageState();
}

class _AddUtilityPageState extends State<AddUtilityPage> {
  final _formKey = GlobalKey<FormState>();
  final _placeNameController = TextEditingController();
  final _utilityOldReadingController = TextEditingController();
  final _utilityNewReadingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Utility'),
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
                controller: _utilityOldReadingController,
                decoration: const InputDecoration(labelText: 'Old Reading'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an old reading';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _utilityNewReadingController,
                decoration: const InputDecoration(labelText: 'New Reading'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a new reading';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final newUtility = Utility(
                      placeName: _placeNameController.text,
                      utilityOldReading: int.parse(_utilityOldReadingController.text),
                      utilityNewReading: int.parse(_utilityNewReadingController.text),
                    );
                    Provider.of<UtilityProvider>(context, listen: false)
                        .addUtility(newUtility);
                    Navigator.pop(context);
                  }
                },
                child: const Text('Add Utility'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
