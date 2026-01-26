
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class UtilityPage extends StatelessWidget {
  const UtilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Utility', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _buildUtilityCard(context, icon: Icons.receipt_long, label: 'Generate Bills'),
            _buildUtilityCard(context, icon: Icons.group, label: 'Tenant List'),
            _buildUtilityCard(context, icon: Icons.history, label: 'Transaction History'),
            _buildUtilityCard(context, icon: Icons.person_add, label: 'Add Tenant'),
            _buildUtilityCard(context, icon: Icons.real_estate_agent, label: 'Properties'),
            _buildUtilityCard(context, icon: Icons.settings, label: 'Settings'),
          ],
        ),
      ),
    );
  }

  Widget _buildUtilityCard(BuildContext context, {required IconData icon, required String label}) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () { /* Add navigation logic */ },
        borderRadius: BorderRadius.circular(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: Theme.of(context).primaryColor),
            const SizedBox(height: 16),
            Text(
              label,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
