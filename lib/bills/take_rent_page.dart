import 'package:flutter/material.dart';
import 'package:myapp/bills/bill.dart';
import 'package:myapp/style.dart';

class TakeRentPage extends StatefulWidget {
  final Bill bill;

  const TakeRentPage({super.key, required this.bill});

  @override
  State<TakeRentPage> createState() => _TakeRentPageState();
}

class _TakeRentPageState extends State<TakeRentPage> {
  final _formKey = GlobalKey<FormState>();
  final _currentReadingController = TextEditingController();
  final _paidAmountController = TextEditingController();

  double _unitsConsumed = 0;
  double _electricityPayable = 0;
  double _totalAmount = 0;
  double _balanceDue = 0;

  @override
  void initState() {
    super.initState();
    _currentReadingController.text = widget.bill.currentMeterReading.toString();
    _totalAmount = widget.bill.totalAmount;
    _balanceDue = widget.bill.totalAmount;
    _electricityPayable = widget.bill.electricityPayable;
    _unitsConsumed =
        widget.bill.currentMeterReading - widget.bill.previousMeterReading;

    _currentReadingController.addListener(_calculateBill);
    _paidAmountController.addListener(_calculateBill);
  }

  void _calculateBill() {
    final currentReading =
        double.tryParse(_currentReadingController.text) ??
            widget.bill.currentMeterReading;
    final paidAmount = double.tryParse(_paidAmountController.text) ?? 0;

    setState(() {
      _unitsConsumed = currentReading - widget.bill.previousMeterReading;
      if (_unitsConsumed < 0) _unitsConsumed = 0;
      _electricityPayable = _unitsConsumed * widget.bill.electricityRate;
      _totalAmount = widget.bill.rentAmount +
          _electricityPayable +
          widget.bill.waterCharges +
          widget.bill.wifiCharges;
      _balanceDue = _totalAmount - paidAmount;
    });
  }

  @override
  void dispose() {
    _currentReadingController.dispose();
    _paidAmountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Take Rent from ${widget.bill.tenant.name}', style: kTitleTextStyle.copyWith(color: Colors.white)),
        backgroundColor: kPrimaryColor,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildInputCard(),
              const SizedBox(height: 20),
              _buildSummaryCard(),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // TODO: Implement receipt generation and saving logic
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('Rent collected successfully!'),
                          backgroundColor: Colors.green,
                      ),
                    );
                    Navigator.pop(context); // Go back to BillDetailsPage
                    Navigator.pop(context); // Go back to RoomListPage
                  }
                },
                style: kElevatedButtonStyle,
                child: const Text('Collect Rent & Generate Receipt'),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildInputCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
            children: [
              TextFormField(
                controller: _currentReadingController,
                decoration: kInputDecoration('Current Meter Reading'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter current meter reading';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Please enter a valid number';
                  }
                  if (double.parse(value) < widget.bill.previousMeterReading) {
                    return 'Current reading cannot be less than previous reading';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _paidAmountController,
                decoration: kInputDecoration('Paid Amount'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the amount paid';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Please enter a valid number';
                  }
                  return null;
                },
              ),
            ],
        ),
      )
    );
  }

  Widget _buildSummaryCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Bill Summary', style: kSubheadingTextStyle),
            const Divider(),
            _buildBillRow(
                'Units Consumed', _unitsConsumed.toStringAsFixed(2)),
            _buildBillRow('Electricity Payable',
                '₹${_electricityPayable.toStringAsFixed(2)}'),
            const Divider(),
            _buildTotalSection(
                'Total Bill', '₹${_totalAmount.toStringAsFixed(2)}'),
            _buildTotalSection(
                'Balance Due', '₹${_balanceDue.toStringAsFixed(2)}'),
          ],
        ),
      ),
    );
  }


  Widget _buildBillRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(title, style: kBodyTextStyle), Text(value, style: kBodyTextStyle)],
      ),
    );
  }

  Widget _buildTotalSection(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: kTitleTextStyle),
          Text(value, style: kTitleTextStyle.copyWith(color: kPrimaryColor)),
        ],
      ),
    );
  }
}
