import 'package:flutter/material.dart';
import 'package:myapp/properties/property.dart';
import 'package:myapp/rooms/room.dart';
import 'package:myapp/style.dart';

class AddRoomPage extends StatefulWidget {
  final Function(Room) onAddRoom;
  final Property property;

  const AddRoomPage({super.key, required this.onAddRoom, required this.property});

  @override
  State<AddRoomPage> createState() => _AddRoomPageState();
}

class _AddRoomPageState extends State<AddRoomPage> {
  final _formKey = GlobalKey<FormState>();
  final _roomNumberController = TextEditingController();
  final _floorController = TextEditingController();
  final _rentAmountController = TextEditingController();
  final _depositAmountController = TextEditingController();
  final _electricityMeterNumberController = TextEditingController();
  final _previousMeterReadingController = TextEditingController();
  RoomStatus _selectedStatus = RoomStatus.available;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Room'),
        backgroundColor: kPrimaryColor,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _roomNumberController,
                decoration: kInputDecoration('Room No / Name'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a room number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _floorController,
                decoration: kInputDecoration('Floor (optional)'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _rentAmountController,
                decoration: kInputDecoration('Rent Amount'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a rent amount';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _depositAmountController,
                decoration: kInputDecoration('Deposit Amount'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a deposit amount';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _electricityMeterNumberController,
                decoration: kInputDecoration('Electricity Meter No'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an electricity meter number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _previousMeterReadingController,
                decoration: kInputDecoration('Previous Meter Reading'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a previous meter reading';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<RoomStatus>(
                initialValue: _selectedStatus,
                decoration: kInputDecoration('Room Status'),
                items: RoomStatus.values.map((status) {
                  return DropdownMenuItem(
                      value: status, child: Text(status.name));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedStatus = value!;
                  });
                },
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final newRoom = Room(
                      id: DateTime.now().toString(),
                      roomNumber: _roomNumberController.text,
                      floor: _floorController.text,
                      rentAmount: double.parse(_rentAmountController.text),
                      depositAmount:
                          double.parse(_depositAmountController.text),
                      electricityMeterNumber:
                          _electricityMeterNumberController.text,
                      previousMeterReading:
                          double.parse(_previousMeterReadingController.text),
                      status: _selectedStatus,
                    );
                    widget.onAddRoom(newRoom);
                    Navigator.pop(context);
                  }
                },
                style: kElevatedButtonStyle,
                child: const Text('Add Room'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
