import 'package:flutter/material.dart';

class ReceiptPage extends StatelessWidget {
  final Map<String, String> receiptDetails;

  const ReceiptPage({super.key, required this.receiptDetails});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Receipt'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: Text(
                    'Shiv Residency',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 8),
                Center(child: Text('2025', style: Theme.of(context).textTheme.bodySmall)),
                const SizedBox(height: 16),
                Text('Receipt No: ${receiptDetails['receiptNo']} (Date: ${receiptDetails['date']})'),
                const SizedBox(height: 8),
                Text('Room ${receiptDetails['roomNo']} - ${receiptDetails['tenantName']}'),
                const Divider(height: 32),
                _buildAmountRow('Monthly Rent', receiptDetails['monthlyRent']!),
                _buildAmountRow('Previous Due', receiptDetails['previousDue']!),
                _buildAmountRow('Paid Amount', receiptDetails['paidAmount']!),
                _buildAmountRow('Remaining Balance', receiptDetails['remainingBalance']!),
                const Divider(height: 32),
                _buildAmountRow('Total', receiptDetails['total']!, isTotal: true),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(onPressed: () {}, child: const Text('Download DPT')),
                    ElevatedButton(onPressed: () {}, child: const Text('Share Receipt')),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAmountRow(String label, String amount, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontWeight: isTotal ? FontWeight.bold : FontWeight.normal)),
          Text('₹$amount', style: TextStyle(fontWeight: isTotal ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }
}
