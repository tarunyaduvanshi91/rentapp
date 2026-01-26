
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class TakeRentPage extends StatefulWidget {
  const TakeRentPage({super.key});

  @override
  _TakeRentPageState createState() => _TakeRentPageState();
}

class _TakeRentPageState extends State<TakeRentPage> {
  DateTime _selectedDate = DateTime(2025, 12, 1);
  final TextEditingController _newReadingController = TextEditingController();
  bool _meterNotEntered = true;
  double _oldReading = 4175;
  double _previousBalance = 500;
  double _rent = 4150;
  double _electricityRate = 2.0;
  double _newReading = 0;
  double _unitsConsumed = 0;
  double _electricityBill = 0;
  double _total = 0;

  @override
  void initState() {
    super.initState();
    _newReadingController.addListener(_calculateRent);
    _calculateRent();
  }

  void _calculateRent() {
    setState(() {
      _newReading = double.tryParse(_newReadingController.text) ?? 0;
      if (_newReading > 0 && _newReading >= _oldReading) {
        _unitsConsumed = _newReading - _oldReading;
        _electricityBill = _unitsConsumed * _electricityRate;
        _meterNotEntered = false;
      } else {
        _unitsConsumed = 0;
        _electricityBill = 0;
        _meterNotEntered = true;
      }
      _total = _rent + _previousBalance + _electricityBill + 260; // 260 is for 'Same as Prev Month'
    });
  }

  void _changeMonth(int increment) {
    setState(() {
      _selectedDate = DateTime(_selectedDate.year, _selectedDate.month + increment, 1);
    });
  }
  void _changeYear(int increment) {
    setState(() {
      _selectedDate = DateTime(_selectedDate.year + increment, _selectedDate.month, 1);
    });
  }


  @override
  void dispose() {
    _newReadingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          _meterNotEntered ? 'January 2026' : 'December',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        centerTitle: false,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          if (!_meterNotEntered)
            IconButton(
              icon: const Icon(Icons.search, color: Colors.black),
              onPressed: () {},
            )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _meterNotEntered ? _buildMonthSelector() : _buildYearSelector(),
          const SizedBox(height: 20),
          _buildRentCard(currencyFormat),
          const SizedBox(height: 20),
          _buildBillSummary(currencyFormat),
          const SizedBox(height: 20),
          _buildActionButtons(),
        ],
      ),
    );
  }

  Widget _buildYearSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(icon: const Icon(Icons.chevron_left), onPressed: () => _changeYear(-1)),
          Text(
            _selectedDate.year.toString(),
            style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          IconButton(icon: const Icon(Icons.chevron_right), onPressed: () => _changeYear(1)),
        ],
      ),
    );
  }

  Widget _buildMonthSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(icon: const Icon(Icons.chevron_left, size: 28), onPressed: () => _changeMonth(-1)),
          Text(
            '${DateFormat('MMMM').format(_selectedDate)} - ${_selectedDate.year}',
            style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          IconButton(icon: const Icon(Icons.chevron_right, size: 28), onPressed: () => _changeMonth(1)),
        ],
      ),
    );
  }

  Widget _buildRentCard(NumberFormat currencyFormat) {
    return Card(
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Room 101 + 4150', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
                Row(
                  children: [
                    Text(currencyFormat.format(_rent), style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
                    const Icon(Icons.arrow_drop_down, color: Colors.grey),
                  ],
                )
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildReadingColumn('Old', _oldReading.toInt().toString(), currencyFormat.format(5750)),
                const SizedBox(height: 60, child: VerticalDivider()),
                _meterNotEntered ? _buildNewReadingInput() : _buildReadingColumn('New', _newReading.toInt().toString(), currencyFormat.format(250)),
              ],
            ),
            const Divider(height: 30),
            _buildDetailRow('Previous Balance', currencyFormat.format(_previousBalance), highlight: true),
            _buildDetailRow('10 * 25', currencyFormat.format(260)),
            _buildDetailRow('Same As Prev Month', ''),
          ],
        ),
      ),
    );
  }

  Widget _buildReadingColumn(String title, String reading, String amount) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(title, style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[600])),
        const SizedBox(height: 4),
        Text(reading, style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(amount, style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey[800])),
      ],
    );
  }

  Widget _buildNewReadingInput() {
    return Column(
      children: [
        Text('New Reading', style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[600])),
        SizedBox(
          width: 80,
          child: TextField(
            controller: _newReadingController,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            decoration: InputDecoration(
              hintText: 'Enter',
              hintStyle: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.grey[400]),
              border: InputBorder.none,
            ),
            style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value, {bool highlight = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: GoogleFonts.poppins(fontSize: 16, color: highlight ? Colors.redAccent : Colors.grey[700], fontWeight: highlight ? FontWeight.bold : FontWeight.normal)),
          Text(value, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey[800])),
        ],
      ),
    );
  }

  Widget _buildBillSummary(NumberFormat currencyFormat) {
    return Card(
      elevation: 0,
      color: Colors.grey[50],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total', style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold)),
                Text(
                  currencyFormat.format(_total),
                  style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('No Amt Paid 3', style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[600])),
              ],
            ),
            const Divider(height: 30),
            Text(
              'Bill No: 165 | ${DateFormat('EEE, d MMM | h:mm a').format(DateTime.now())}',
              style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[500]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.download_for_offline_outlined),
            label: const Text('Download PDF'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              textStyle: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
              side: BorderSide(color: Theme.of(context).primaryColor),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.share),
            label: const Text('Share Receipt'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              textStyle: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ],
    );
  }
}
