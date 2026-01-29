import 'package:flutter/material.dart';
import 'package:myapp/models/room.dart';
import 'package:myapp/providers/room_provider.dart';
import 'package:provider/provider.dart';

class AddEditRoomPage extends StatefulWidget {
  final Room? room;
  final String placeId; // To link room to a place

  const AddEditRoomPage({super.key, this.room, required this.placeId});

  @override
  State<AddEditRoomPage> createState() => _AddEditRoomPageState();
}

class _AddEditRoomPageState extends State<AddEditRoomPage> {
  final _formKey = GlobalKey<FormState>();
  // Use a map to hold form data, which is more flexible
  final Map<String, dynamic> _formData = {};
  final _nameController = TextEditingController();
  final _rentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.room != null) {
      // If editing, populate form with existing room data
      _nameController.text = widget.room!.roomNo ?? '';
      _rentController.text = (widget.room!.roomRent ?? 0).toString();
      // Pre-fill other form fields from the room object if they exist
      _formData['roomType'] = widget.room!.roomType;
      // ... and so on for other fields
    } else {
      // If adding, initialize with default values
      _nameController.text = '';
      _rentController.text = '';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _rentController.dispose();
    super.dispose();
  }

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      // Create a new Room object from the form data
      final newRoom = Room(
        roomId: widget.room?.roomId, // Keep existing ID if editing
        roomNo: _nameController.text,
        roomRent: int.tryParse(_rentController.text),
        placeName: widget.placeId, // Link to the place
        // Assign other fields from _formData
        roomType: _formData['roomType'],
        // ... and so on for the rest of the fields
      );

      final roomProvider = Provider.of<RoomProvider>(context, listen: false);
      if (widget.room == null) {
        roomProvider.addRoom(newRoom);
      } else {
        // Assuming you have an updateRoom method in your provider
        // roomProvider.updateRoom(newRoom);
      }

      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.room == null ? 'Add Room' : 'Edit Room'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _saveForm,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Room Name *',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a room name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _rentController,
                decoration: const InputDecoration(
                  labelText: 'Rent *',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter rent amount';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Please enter a valid number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              // Add more form fields for other Room properties as needed
              // For example:
              TextFormField(
                initialValue: _formData['roomType'],
                decoration: const InputDecoration(
                  labelText: 'Room Type',
                  border: OutlineInputBorder(),
                ),
                onSaved: (value) {
                  _formData['roomType'] = value;
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
