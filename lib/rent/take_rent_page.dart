import 'package:flutter/material.dart';
import 'package:myapp/models/room.dart'; // Corrected import

class TakeRentPage extends StatefulWidget {
  final Room room;

  const TakeRentPage({super.key, required this.room});

  @override
  State<TakeRentPage> createState() => _TakeRentPageState();
}

class _TakeRentPageState extends State<TakeRentPage> {
  final _formKey = GlobalKey<FormState>();
  int _currentReading = 0;
  late double _totalRent;
  int _unitsConsumed = 0;
  double _electricityCost = 0.0;
  int _lastReading = 0; // To store the last reading from the room model

  @override
  void initState() {
    super.initState();
    // Use the fields from the correct Room model
    _lastReading = widget.room.reading ?? 0;
    _currentReading = _lastReading; // Initialize current reading with the last reading
    _unitsConsumed = 0;
    _electricityCost = 0.0;
    _totalRent = (widget.room.roomRent ?? 0).toDouble();
    _calculateTotalRent(); // Initial calculation
  }

  void _calculateTotalRent() {
    setState(() {
      // Use the fields from the correct Room model, with null checks
      final double perUnitCost = (widget.room.perUnitCostOfSingleRoom ?? 0).toDouble();

      if (_currentReading >= _lastReading) {
        _unitsConsumed = _currentReading - _lastReading;
        _electricityCost = _unitsConsumed * perUnitCost;
        _totalRent = (widget.room.roomRent ?? 0).toDouble() + _electricityCost;
      } else {
        // Handle case where current reading is less than last reading (e.g., meter reset)
        _unitsConsumed = 0;
        _electricityCost = 0.0;
        _totalRent = (widget.room.roomRent ?? 0).toDouble();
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
                // Use correct field for room name
                Text('Room: ${widget.room.roomNo ?? 'N/A'}', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                // Use correct field for rent
                Text('Base Rent: ₹${widget.room.roomRent ?? 0}', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 20),
                TextFormField(
                  // Initialize with the last reading from the room
                  initialValue: _currentReading.toString(),
                  decoration: const InputDecoration(
                    labelText: 'Current Meter Reading',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  onChanged: (value) {
                    // No need for setState here as it's called in _calculateTotalRent
                    _currentReading = int.tryParse(value) ?? _lastReading;
                    _calculateTotalRent();
                  },
                ),
                const SizedBox(height: 20),
                // Display the last meter reading from the room
                _buildRentDetailRow('Last Meter Reading:', '$_lastReading'),
                _buildRentDetailRow('Current Meter Reading:', '$_currentReading'),
                const SizedBox(height: 8),
                _buildRentDetailRow('Units Consumed:', '$_unitsConsumed'),
                const SizedBox(height: 8),
                // Use correct field for per unit cost
                _buildRentDetailRow('Per Unit Cost:', '₹${(widget.room.perUnitCostOfSingleRoom ?? 0).toStringAsFixed(2)}'),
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
          // Use correct field for room name
          SnackBar(content: Text('Rent of ₹$_totalRent for ${widget.room.roomNo ?? 'N/A'} collected!')),
        );
        Navigator.pop(context);
      },
      child: const Text('Take Rent', style: TextStyle(fontSize: 18)),
    );
  }
}
