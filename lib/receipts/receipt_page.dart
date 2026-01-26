import 'package:flutter/material.dart';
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
        title: const Text('Receipt'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Bill No: ${receipt.billNumber}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      DateFormat.yMMMd().format(receipt.date),
                      style: const TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ],
                ),
                const Divider(),
                Text('Room: ${receipt.room.name}', style: const TextStyle(fontSize: 16)),
                Text('Tenant: ${receipt.tenant?.name ?? 'N/A'}', style: const TextStyle(fontSize: 16)),
                const Divider(),
                _buildReceiptRow('Old Balance', receipt.oldBalance),
                _buildReceiptRow('Rent', receipt.rent),
                _buildReceiptRow('Electricity', receipt.electricityCharges),
                _buildReceiptRow('Water', receipt.waterCharges),
                _buildReceiptRow('Internet', receipt.wifiCharges),
                _buildReceiptRow('House Cleaning', receipt.houseCleaning),
                const Divider(),
                _buildReceiptRow('Grand Total', receipt.grandTotal, isBold: true),
                const Divider(),
                _buildReceiptRow('Paid Amount', receipt.paidAmount),
                _buildReceiptRow('Balance Due', receipt.balanceDue, isBold: true),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final pdfPath = await generatePdf(receipt);
          final xFile = XFile(pdfPath);
          Share.shareXFiles([xFile], text: 'Here is your receipt.');
        },
        child: const Icon(Icons.share),
      ),
    );
  }

  Widget _buildReceiptRow(String label, double amount, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            amount.toStringAsFixed(2),
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
