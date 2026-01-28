import 'package:flutter/material.dart';
import 'package:myapp/rooms/room.dart';

class TakeRentPage extends StatefulWidget {
  final Room room;

  const TakeRentPage({super.key, required this.room});

  @override
  State<TakeRentPage> createState() => _TakeRentPageState();
}

class _TakeRentPageState extends State<TakeRentPage> {
  final _formKey = GlobalKey<FormState>();
  int _currentReading = 0; // Initialize to 0 or a reasonable default
  late double _totalRent;
  int _unitsConsumed = 0;
  double _electricityCost = 0.0;

  @override
  void initState() {
    super.initState();
    // Removed dependency on widget.room.lastMeterReading
    _currentReading = 0; // Start with 0 as there's no last reading available from Room model
    _unitsConsumed = 0;
    _electricityCost = 0.0;
    _totalRent = widget.room.rent;
  }

  void _calculateTotalRent() {
    setState(() {
      // Temporarily set lastReading and perUnitCost to 0 to avoid errors
      // as these fields are no longer in the Room model.
      final int lastReading = 0; // No longer available from Room model
      final double perUnitCost = 0.0; // No longer available from Room model

      if (_currentReading >= lastReading) {
        _unitsConsumed = _currentReading - lastReading;
        _electricityCost = _unitsConsumed * perUnitCost;
        _totalRent = widget.room.rent + _electricityCost;
      } else {
        // Handle case where current reading is less than last reading (e.g., meter reset)
        _unitsConsumed = 0;
        _electricityCost = 0.0;
        _totalRent = widget.room.rent;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Take Rent'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Room: ${widget.room.name}', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Text('Base Rent: ₹${widget.room.rent}', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 20),
                TextFormField(
                  initialValue: _currentReading.toString(),
                  decoration: const InputDecoration(
                    labelText: 'Current Meter Reading',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  onChanged: (value) {
                    setState(() {
                      _currentReading = int.tryParse(value) ?? 0; // Changed default to 0
                      _calculateTotalRent();
                    });
                  },
                ),
                const SizedBox(height: 20),
                // Removed _buildRentDetailRow('Last Meter Reading:', ...)
                _buildRentDetailRow('Current Meter Reading:', '$_currentReading'),
                const SizedBox(height: 8),
                _buildRentDetailRow('Units Consumed:', '$_unitsConsumed'),
                const SizedBox(height: 8),
                _buildRentDetailRow('Electricity Cost:', '₹${_electricityCost.toStringAsFixed(2)}'),
                const SizedBox(height: 20),
                const Divider(),
                const SizedBox(height: 20),
                _buildTotalRentSection(),
                const SizedBox(height: 40),
                _buildTakeRentButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRentDetailRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: Theme.of(context).textTheme.bodyLarge),
        Text(value, style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildTotalRentSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Total Rent:',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        Text(
          '₹${_totalRent.toStringAsFixed(2)}',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.green, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildTakeRentButton() {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Rent of ₹$_totalRent for ${widget.room.name} collected!')),
        );
        Navigator.pop(context);
      },
      child: const Text('Take Rent', style: TextStyle(fontSize: 18)),
    );
  }
}