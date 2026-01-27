import 'package:flutter/material.dart';
import 'package:myapp/rooms/room.dart';

class AddRoomPage extends StatefulWidget {
  final Function(Room) onAdd;

  const AddRoomPage({super.key, required this.onAdd});

  @override
  AddRoomPageState createState() => AddRoomPageState();
}

class AddRoomPageState extends State<AddRoomPage> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  String _type = '';
  double _rent = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Room'),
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
                decoration: const InputDecoration(labelText: 'Type'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a type';
                  }
                  return null;
                },
                onSaved: (value) {
                  _type = value!;
                },
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Rent'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || double.tryParse(value) == null) {
                    return 'Please enter a valid rent amount';
                  }
                  return null;
                },
                onSaved: (value) {
                  _rent = double.parse(value!);
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    final newRoom = Room(
                      id: DateTime.now().toString(),
                      name: _name,
                      type: _type,
                      rent: _rent,
                      tenant: null,
                    );
                    widget.onAdd(newRoom);
                    Navigator.pop(context);
                  }
                },
                child: const Text('Add Room'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
