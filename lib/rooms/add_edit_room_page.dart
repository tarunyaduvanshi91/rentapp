import 'package:flutter/material.dart';
import 'package:myapp/providers/room_provider.dart';
import 'package:myapp/rooms/room.dart';
import 'package:provider/provider.dart';

class AddEditRoomPage extends StatefulWidget {
  final Room? room;

  const AddEditRoomPage({super.key, this.room});

  @override
  State<AddEditRoomPage> createState() => _AddEditRoomPageState();
}

class _AddEditRoomPageState extends State<AddEditRoomPage> {
  final _formKey = GlobalKey<FormState>();
  late Room _room;
  final _nameController = TextEditingController();
  final _rentController = TextEditingController();
  final _colorSeparatorController = TextEditingController();
  final _roomRemarksController = TextEditingController();
  final _meterNoNameController = TextEditingController();
  final _perUnitCostController = TextEditingController();
  final _lastMeterReadingController = TextEditingController();
  final _roomSizeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _room = widget.room ??
        Room(
          id: '',
          name: 'R1',
          rent: 5500,
          colorSeparator: 'Cream',
          roomType: '1 BHK',
          rentCalculationMethod: RentCalculationMethod.FIXED,
          electricityType: 'Metered',
          meterNoName: 'RIGHT',
          lastMeterReading: 4150,
          perUnitCost: 10.0,
          waterPlan: 'No Cost',
        );

    _nameController.text = _room.name;
    _rentController.text = _room.rent.toString();
    _colorSeparatorController.text = _room.colorSeparator ?? '';
    _roomRemarksController.text = _room.roomRemarks ?? '';
    _meterNoNameController.text = _room.meterNoName ?? '';
    _perUnitCostController.text = _room.perUnitCost?.toString() ?? '';
    _lastMeterReadingController.text = _room.lastMeterReading?.toString() ?? '';
    _roomSizeController.text = _room.roomSize ?? '';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _rentController.dispose();
    _colorSeparatorController.dispose();
    _roomRemarksController.dispose();
    _meterNoNameController.dispose();
    _perUnitCostController.dispose();
    _lastMeterReadingController.dispose();
    _roomSizeController.dispose();
    super.dispose();
  }

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      final roomProvider = Provider.of<RoomProvider>(context, listen: false);
      if (widget.room == null) {
        roomProvider.addRoom(_room);
      } else {
        roomProvider.updateRoom(_room);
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
              _buildRoomInfoSection(),
              const SizedBox(height: 16),
              _buildRentingDetailsSection(),
              const SizedBox(height: 16),
              _buildElectricityAndWaterDetailsSection(),
              const SizedBox(height: 16),
              _buildFacilitiesSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoomInfoSection() {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(Icons.house, size: 40, color: Colors.deepPurple),
            SizedBox(width: 16),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Create a Brochure',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Text('Generate a professional brochure for your room to share'),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _buildRentingDetailsSection() {
    return Card(
      child: ExpansionTile(
        title: const Text('Renting Details *',
            style: TextStyle(fontWeight: FontWeight.bold)),
        initiallyExpanded: true,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(children: [
                  Expanded(
                      child: _buildTextFormField(
                          'Room Name *', _nameController, (val) {
                    _room = _room.copyWith(name: val);
                  })),
                  const SizedBox(width: 16),
                  Expanded(
                      child: _buildTextFormField(
                          'Rent*', _rentController, (val) {
                    _room =
                        _room.copyWith(rent: double.tryParse(val ?? '') ?? 0);
                  }, keyboardType: TextInputType.number)),
                ]),
                const SizedBox(height: 16),
                Row(children: [
                  Expanded(
                      child: _buildTextFormField(
                          'Color Separator', _colorSeparatorController, (val) {
                    _room = _room.copyWith(colorSeparator: val);
                  })),
                  const SizedBox(width: 16),
                  Expanded(
                      child: _buildDropdownFormField(
                          'Room Type', ['1 BHK', '2 BHK'], _room.roomType,
                          (val) {
                    setState(() {
                      _room = _room.copyWith(roomType: val);
                    });
                  })),
                ]),
                const SizedBox(height: 16),
                _buildTextFormField('Room Remarks', _roomRemarksController,
                    (val) {
                  _room = _room.copyWith(roomRemarks: val);
                }),
                const SizedBox(height: 16),
                const Text('Rent Calculation Method *'),
                Row(children: [
                  Expanded(
                    child: RadioListTile<RentCalculationMethod>(
                      title: const Text('RELATIVE'),
                      value: RentCalculationMethod.RELATIVE,
                      groupValue: _room.rentCalculationMethod,
                      onChanged: (val) => setState(() =>
                          _room = _room.copyWith(rentCalculationMethod: val)),
                    ),
                  ),
                  Expanded(
                    child: RadioListTile<RentCalculationMethod>(
                      title: const Text('FIXED'),
                      value: RentCalculationMethod.FIXED,
                      groupValue: _room.rentCalculationMethod,
                      onChanged: (val) => setState(() =>
                          _room = _room.copyWith(rentCalculationMethod: val)),
                    ),
                  ),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildElectricityAndWaterDetailsSection() {
    return Card(
      child: ExpansionTile(
        title: const Text('Electricity & Water Details',
            style: TextStyle(fontWeight: FontWeight.bold)),
        initiallyExpanded: true,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Electricity Details',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                _buildDropdownFormField(
                    'Electricity Type',
                    ['Metered', 'Fixed'],
                    _room.electricityType,
                    (val) => setState(
                        () => _room = _room.copyWith(electricityType: val))),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                        child: _buildTextFormField(
                            'Meter No/Name', _meterNoNameController, (val) {
                      _room = _room.copyWith(meterNoName: val);
                    })),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildTextFormField(
                          'Per Unit Cost', _perUnitCostController, (val) {
                        _room = _room.copyWith(
                            perUnitCost: double.tryParse(val ?? '') ?? 0);
                      }, keyboardType: TextInputType.number),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildTextFormField(
                    'Meter Reading', _lastMeterReadingController, (val) {
                  _room = _room.copyWith(
                      lastMeterReading: int.tryParse(val ?? '') ?? 0);
                }, keyboardType: TextInputType.number),
                const SizedBox(height: 24),
                const Text('Water Details',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                _buildDropdownFormField(
                    'Water Plan', ['No Cost', 'Fixed'], _room.waterPlan,
                    (val) {
                  setState(() {
                    _room = _room.copyWith(waterPlan: val);
                  });
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFacilitiesSection() {
    return Card(
      child: ExpansionTile(
        title: const Text('Facilities & Additional Info',
            style: TextStyle(fontWeight: FontWeight.bold)),
        initiallyExpanded: true,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                _buildDropdownFormField(
                    'Furnishing Type',
                    ['Unfurnished', 'Semi-Furnished', 'Fully-Furnished'],
                    _room.furnishingType,
                    (val) => setState(
                        () => _room = _room.copyWith(furnishingType: val))),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                        child: _buildTextFormField(
                            'Room Size', _roomSizeController, (val) {
                      _room = _room.copyWith(roomSize: val);
                    })),
                    const SizedBox(width: 16),
                    Expanded(
                        child: _buildDropdownFormField(
                            'Floor', ['Ground', 'First', 'Second'], _room.floor,
                            (val) {
                      setState(() {
                        _room = _room.copyWith(floor: val);
                      });
                    })),
                  ],
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                  label: const Text('Add Facilities'),
                  style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 48)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextFormField(String label, TextEditingController controller,
      Function(String?) onSaved,
      {TextInputType? keyboardType}) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
          labelText: label, border: const OutlineInputBorder()),
      keyboardType: keyboardType,
      onSaved: onSaved,
    );
  }

  Widget _buildDropdownFormField(String label, List<String> items,
      String? value, Function(String?) onChanged) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
          labelText: label, border: const OutlineInputBorder()),
      initialValue: value,
      items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
      onChanged: onChanged,
    );
  }
}