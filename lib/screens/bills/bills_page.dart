import 'package:flutter/material.dart';
import 'package:myapp/providers/bill_provider.dart';
import 'package:myapp/screens/bills/add_bill_page.dart';
import 'package:provider/provider.dart';
import 'package:myapp/models/bill.dart';

class BillsPage extends StatelessWidget {
  const BillsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bills'),
      ),
      body: Consumer<BillProvider>(
        builder: (context, provider, child) {
          if (provider.bills.isEmpty) {
            return const Center(
              child: Text('No bills yet. Add one!'),
            );
          }
          return ListView.builder(
            itemCount: provider.bills.length,
            itemBuilder: (context, index) {
              final bill = provider.bills[index];
              return ListTile(
                title: Text(bill.placeName ?? 'N/A'),
                subtitle: Text('₹${bill.billAmount ?? 0}'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    if (bill.billId != null) {
                      provider.deleteBill(bill.billId!);
                    }
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddBillPage()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
