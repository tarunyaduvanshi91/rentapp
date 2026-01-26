
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Dummy data models
class Tenant {
  final String name;
  final String phone;
  final String room;
  final double outstandingDue;
  final List<PaymentHistory> paymentHistory;

  Tenant({
    required this.name,
    required this.phone,
    required this.room,
    required this.outstandingDue,
    required this.paymentHistory,
  });
}

class PaymentHistory {
  final String month;
  final String status;

  PaymentHistory({required this.month, required this.status});
}

class TenantProfilePage extends StatelessWidget {
  final Tenant tenant;

  const TenantProfilePage({super.key, required this.tenant});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text('Tenant Profile', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildProfileCard(),
            const SizedBox(height: 24),
            _buildPaymentHistoryCard(),
            const SizedBox(height: 24),
            _buildOutstandingDueCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildProfileDetailRow(Icons.person_outline, 'Name', tenant.name),
            const Divider(height: 24),
            _buildProfileDetailRow(Icons.phone_outlined, 'Phone', tenant.phone),
            const Divider(height: 24),
            _buildProfileDetailRow(Icons.room_outlined, 'Room', tenant.room),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileDetailRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey[600]),
        const SizedBox(width: 16),
        Text('$label:', style: GoogleFonts.poppins(fontSize: 14, color: Colors.black54)),
        const Spacer(),
        Text(value, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildPaymentHistoryCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Payment History',
              style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ...tenant.paymentHistory.map((history) => _buildPaymentHistoryRow(history)),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentHistoryRow(PaymentHistory history) {
    Color statusColor;
    IconData statusIcon;

    switch (history.status.toLowerCase()) {
      case 'paid':
        statusColor = Colors.green;
        statusIcon = Icons.check_circle;
        break;
      case 'partial':
        statusColor = Colors.orange;
        statusIcon = Icons.error;
        break;
      default:
        statusColor = Colors.red;
        statusIcon = Icons.cancel;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(history.month, style: GoogleFonts.poppins(fontSize: 16)),
          Row(
            children: [
              Icon(statusIcon, color: statusColor, size: 20),
              const SizedBox(width: 8),
              Text(history.status, style: GoogleFonts.poppins(fontSize: 16, color: statusColor, fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOutstandingDueCard() {
    return Card(
        elevation: 4,
        color: Colors.red[50],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: Colors.red.shade200, width: 1),
        ),
        child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Outstanding Due',
                  style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.red[800]),
                ),
                Text(
                  '₹${tenant.outstandingDue.toStringAsFixed(0)}',
                  style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.red[900]),
                ),
              ],
            )));
  }
}
