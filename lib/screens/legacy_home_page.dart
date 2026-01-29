import 'package:flutter/material.dart';
import 'package:myapp/screens/bills/bills_page.dart';
import 'package:myapp/screens/expenses/expenses_page.dart';
import 'package:myapp/screens/properties/properties_page.dart';
import 'package:myapp/screens/rents/rents_page.dart';
import 'package:myapp/screens/reports/reports_page.dart';
import 'package:myapp/screens/settings/settings_page.dart';
import 'package:myapp/screens/tenants/tenants_page.dart';
import 'package:myapp/screens/utilities/utilities_page.dart';

class LegacyHomePage extends StatelessWidget {
  const LegacyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RentGet'),
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16.0),
        childAspectRatio: 8.0 / 9.0,
        children: <Widget>[
          _buildCard(context, 'Properties', Icons.business, () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const PropertiesPage()));
          }),
          _buildCard(context, 'Tenants', Icons.people, () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const TenantsPage()));
          }),
          _buildCard(context, 'Rents', Icons.attach_money, () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const RentsPage()));
          }),
          _buildCard(context, 'Utilities', Icons.lightbulb_outline, () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const UtilitiesPage()));
          }),
          _buildCard(context, 'Bills', Icons.receipt, () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const BillsPage()));
          }),
          _buildCard(context, 'Expenses', Icons.money_off, () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const ExpensesPage()));
          }),
          _buildCard(context, 'Reports', Icons.assessment, () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const ReportsPage()));
          }),
          _buildCard(context, 'Settings', Icons.settings, () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsPage()));
          }),
        ],
      ),
    );
  }

  Widget _buildCard(
      BuildContext context, String title, IconData icon, VoidCallback onTap) {
    return Card(
      elevation: 2.0,
      margin: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Icon(icon, size: 48.0, color: Theme.of(context).primaryColor),
            const SizedBox(height: 16.0),
            Text(title, style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
      ),
    );
  }
}
