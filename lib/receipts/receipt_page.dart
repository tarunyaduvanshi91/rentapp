
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:myapp/receipts/pdf_generator.dart';
import 'package:myapp/receipts/receipt.dart';
import 'package:share_plus/share_plus.dart';

class ReceiptPage extends StatelessWidget {
  final Receipt receipt;

  const ReceiptPage({super.key, required this.receipt});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Payment Receipt', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                const SizedBox(height: 24),
                _buildTenantDetails(),
                const Divider(height: 30, thickness: 1),
                _buildPaymentDetails(context), // Pass context here
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final pdfPath = await generatePdf(receipt.room, receipt.paidAmount);
          final xFile = XFile(pdfPath);
          Share.shareXFiles([xFile], text: 'Here is your rent receipt.');
        },
        label: const Text('Share Receipt'),
        icon: const Icon(Icons.share),
        backgroundColor: Theme.of(context).primaryColor,
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'RECEIPT',
              style: GoogleFonts.oswald(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black)
            ),
            Text(
              'Receipt No: #${receipt.hashCode.toString().substring(0, 6)}',
              style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[700])
            ),
          ],
        ),
        Text(
          DateFormat('dd MMM, yyyy').format(receipt.paymentDate),
          style: GoogleFonts.poppins(fontSize: 16, color: Colors.black54)
        ),
      ],
    );
  }

  Widget _buildTenantDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'BILLED TO',
          style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600], letterSpacing: 1)
        ),
        const SizedBox(height: 8),
        Text(
          receipt.room.tenantName,
          style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          'Room No: ${receipt.room.roomNumber}',
          style: GoogleFonts.poppins(fontSize: 16, color: Colors.black54),
        ),
      ],
    );
  }

  Widget _buildPaymentDetails(BuildContext context) { // Accept context here
    final formatter = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'PAYMENT SUMMARY',
          style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600], letterSpacing: 1)
        ),
        const SizedBox(height: 12),
        _buildDetailRow(context, 'Monthly Rent', formatter.format(receipt.room.rentAmount)),
        const SizedBox(height: 20),
        const Divider(),
        const SizedBox(height: 10),
        _buildDetailRow(
          context,
          'Amount Paid',
          formatter.format(receipt.paidAmount),
          isTotal: true
        ),
      ],
    );
  }

  Widget _buildDetailRow(BuildContext context, String title, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? Colors.black : Colors.black54,
            ),
          ),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: isTotal ? 20 : 16,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
              color: isTotal ? Theme.of(context).primaryColor : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
