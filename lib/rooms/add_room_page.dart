import 'package:flutter/material.dart';
import 'package:myapp/models/room.dart';
import 'package:myapp/providers/room_provider.dart';
import 'package:provider/provider.dart';

class AddRoomPage extends StatefulWidget {
  final String placeId;

  const AddRoomPage({super.key, required this.placeId});

  @override
  AddRoomPageState createState() => AddRoomPageState();
}

class AddRoomPageState extends State<AddRoomPage> {
  final _formKey = GlobalKey<FormState>();
  String _roomNo = '';
  int _roomRent = 0;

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
                decoration: const InputDecoration(labelText: 'Room No.'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a room number';
                  }
                  return null;
                },
                onSaved: (value) {
                  _roomNo = value!;
                },
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Rent'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || int.tryParse(value) == null) {
                    return 'Please enter a valid rent amount';
                  }
                  return null;
                },
                onSaved: (value) {
                  _roomRent = int.parse(value!);
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    final newRoom = Room(
                      // roomId will be handled by the database
                      roomNo: _roomNo,
                      roomRent: _roomRent,
                      placeName: widget.placeId, // Use the passed placeId
                      roomTimestamp: DateTime.now().toIso8601String(),
                    );
                    Provider.of<RoomProvider>(context, listen: false).addRoom(newRoom);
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
