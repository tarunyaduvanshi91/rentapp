import 'package:flutter/material.dart';
import 'package:myapp/providers/bill_provider.dart';
import 'package:myapp/providers/expense_provider.dart';
import 'package:myapp/providers/property_provider.dart';
import 'package:myapp/providers/rent_provider.dart';
import 'package:myapp/providers/tenant_provider.dart';
import 'package:myapp/providers/utility_provider.dart';
import 'package:provider/provider.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reports'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Consumer<PropertyProvider>(
              builder: (context, provider, child) {
                return Text('Total Properties: ${provider.properties.length}');
              },
            ),
            Consumer<TenantProvider>(
              builder: (context, provider, child) {
                return Text('Total Tenants: ${provider.tenants.length}');
              },
            ),
            Consumer<RentProvider>(
              builder: (context, provider, child) {
                final totalRent = provider.rents
                    .fold(0.0, (sum, item) => sum + item.amount);
                return Text('Total Rent: ₹${totalRent.toStringAsFixed(2)}');
              },
            ),
            Consumer<UtilityProvider>(
              builder: (context, provider, child) {
                final totalUtilities = provider.utilities.fold(
                    0,
                    (sum, item) =>
                        sum +
                        ((item.utilityNewReading ?? 0) -
                            (item.utilityOldReading ?? 0)));
                return Text(
                    'Total Utilities Usage: ${totalUtilities.toStringAsFixed(2)}');
              },
            ),
            Consumer<BillProvider>(
              builder: (context, provider, child) {
                final totalBills = provider.bills
                    .fold(0.0, (sum, item) => sum + (item.billAmount ?? 0));
                return Text('Total Bills: ₹${totalBills.toStringAsFixed(2)}');
              },
            ),
            Consumer<ExpenseProvider>(
              builder: (context, provider, child) {
                final totalExpenses = provider.expenses
                    .fold(0.0, (sum, item) => sum + item.amount);
                return Text(
                    'Total Expenses: ₹${totalExpenses.toStringAsFixed(2)}');
              },
            ),
          ],
        ),
      ),
    );
  }
}
