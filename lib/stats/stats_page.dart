
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class StatsPage extends StatelessWidget {
  const StatsPage({super.key});

  // Dummy data
  final double _total = 24500;
  final double _collected = 18000;
  final double _due = 6500;

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0);

    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildDashboardCard(currencyFormat),
            const SizedBox(height: 24),
            _buildActionCard(
              title: 'Search Rooms',
              icon: Icons.search,
              onTap: () { /* Add search functionality */ },
            ),
            const SizedBox(height: 16),
            _buildActionCard(
              title: 'Add Room',
              icon: Icons.add,
              onTap: () { /* Add room functionality */ },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDashboardCard(NumberFormat currencyFormat) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildStatRow('Total', _total, currencyFormat, Colors.blue.shade800),
            const Divider(height: 24),
            _buildStatRow('Collected', _collected, currencyFormat, Colors.green.shade800),
            const SizedBox(height: 12),
            _buildStatRow('Due', _due, currencyFormat, Colors.red.shade800, isDue: true),
          ],
        ),
      ),
    );
  }

  Widget _buildStatRow(String label, double amount, NumberFormat format, Color color, {bool isDue = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
        Text(
          format.format(amount),
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildActionCard( {required String title, required IconData icon, required VoidCallback onTap}) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
              const Icon(Icons.arrow_forward_ios, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
