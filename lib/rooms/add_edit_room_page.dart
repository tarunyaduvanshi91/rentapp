import 'package:flutter/material.dart';
import 'package:myapp/providers/room_provider.dart';
import 'package:myapp/rooms/room.dart';
import 'package:provider/provider.dart';

class AddEditRoomPage extends StatefulWidget {
  final Room? room;
  final String placeId; // New parameter to link room to a place

  const AddEditRoomPage({super.key, this.room, required this.placeId});

  @override
  State<AddEditRoomPage> createState() => _AddEditRoomPageState();
}

class _AddEditRoomPageState extends State<AddEditRoomPage> {
  final _formKey = GlobalKey<FormState>();
  late Room _room;
  final _nameController = TextEditingController();
  final _rentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _room = widget.room ??
        Room(
          id: '',
          placeId: widget.placeId, // Use the provided placeId
          name: '',
          rent: 0.0,
        );

    _nameController.text = _room.name;
    _rentController.text = _room.rent.toString();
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

      final newRoom = Room(
        id: widget.room?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        placeId: _room.placeId,
        name: _nameController.text,
        rent: double.tryParse(_rentController.text) ?? 0.0,
      );

      final roomProvider = Provider.of<RoomProvider>(context, listen: false);
      // Since updateRoom was removed, we only use addRoom.
      // In a real app, you'd have a separate update method in the provider
      // and pass the full updated object. For now, this acts as both add/simple update.
      roomProvider.addRoom(newRoom); // If ID matches existing, it might replace in provider logic, otherwise adds new.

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
                  if (double.tryParse(value) == null) {
                    return 'Please enter a valid number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              // You can add a text field or picker for placeId if rooms can be moved between places,
              // but for now, it's passed via constructor.
              // Example: Text('Associated Place ID: ${widget.placeId}'),
            ],
          ),
        ),
      ),
    );
  }
}