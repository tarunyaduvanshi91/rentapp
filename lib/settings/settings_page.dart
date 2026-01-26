
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _paymentReminders = true;
  bool _offlineMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text('Settings', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildReceiptPreviewCard(),
          const SizedBox(height: 20),
          _buildSettingsToggles(),
        ],
      ),
    );
  }

  Widget _buildReceiptPreviewCard() {
    final currencyFormat = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0);
    const monthlyRent = 5500.0;
    const previousDue = 500.0;
    const paidAmount = 3750.0;
    final remainingBalance = monthlyRent + previousDue - paidAmount;
    final total = monthlyRent + previousDue;


    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Shiv Residency',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Text('Indore'),
            const SizedBox(height: 8),
            const Divider(),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Receipt No: 00125', style: TextStyle(color: Colors.grey[600])),
                Text('Date: Jan 1, 2026', style: TextStyle(color: Colors.grey[600])),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Room 101 - Rahul',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildReceiptRow('Monthly Rent', currencyFormat.format(monthlyRent)),
            _buildReceiptRow('Previous Due', currencyFormat.format(previousDue), isRed: true),
            _buildReceiptRow('Paid Amount', currencyFormat.format(paidAmount)),
            _buildReceiptRow('Remaining Balance', currencyFormat.format(remainingBalance)),
            const Divider(thickness: 1, height: 32),
            _buildReceiptTotalRow('Total', currencyFormat.format(total)),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.download),
                  label: const Text('Download PDF'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue, // Updated color
                    foregroundColor: Colors.white,
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.share),
                  label: const Text('Share Receipt'),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.blue), // Updated color
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildReceiptRow(String title, String amount, {bool isRed = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: TextStyle(color: isRed ? Colors.red : Colors.black)),
          Text(amount, style: TextStyle(color: isRed ? Colors.red : Colors.black, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildReceiptTotalRow(String title, String amount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Text(amount, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue)), // Updated color
      ],
    );
  }

  Widget _buildSettingsToggles() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Column(
          children: [
            SwitchListTile(
              title: const Text('Payment Reminders', style: TextStyle(fontWeight: FontWeight.w500)),
              value: _paymentReminders,
              onChanged: (value) => setState(() => _paymentReminders = value),
              activeColor: Colors.blue, // Updated color
            ),
            const Divider(height: 0, indent: 16, endIndent: 16),
            SwitchListTile(
              title: const Text('Offline Mode', style: TextStyle(fontWeight: FontWeight.w500)),
              value: _offlineMode,
              onChanged: (value) => setState(() => _offlineMode = value),
              activeColor: Colors.blue, // Updated color
            ),
          ],
        ),
      ),
    );
  }
}
