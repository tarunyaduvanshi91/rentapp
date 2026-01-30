import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'property.dart'; // Assuming property.dart is in the same directory

class ModernDashboardScreen extends StatelessWidget {
  const ModernDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // --- 1. STATISTICS CALCULATION ---
    final int totalProperties = dummyProperties.length;
    final int occupiedProperties = 2;
    final double occupancyRate = totalProperties > 0
        ? (occupiedProperties / totalProperties) * 100
        : 0;
    final double totalRevenue = 5500.00; // Example data

    // --- 2. COLOR PALETTE ---
    const Color primaryColor = Color(0xFF6A5AE0); // A vibrant purple
    const Color secondaryColor = Color(0xFFFFAB2E); // A warm yellow/orange
    const Color lightGreyColor = Color(0xFFF5F5F5);
    const Color darkFontColor = Color(0xFF333333);

    return Scaffold(
      backgroundColor: lightGreyColor,
      appBar: AppBar(
        title: Text(
          'Dashboard',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: darkFontColor,
          ),
        ),
        backgroundColor: lightGreyColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: darkFontColor,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.notifications_none_rounded,
              color: darkFontColor,
              size: 28,
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Text(
              'Welcome Back, Manager!',
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: darkFontColor,
              ),
            ),
            Text(
              'Here is your property overview.',
              style: GoogleFonts.inter(
                fontSize: 16,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 30),
            // Horizontal summary cards
            SizedBox(
              height: 160,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildSummaryCard(
                    context,
                    title: 'Total Properties',
                    value: totalProperties.toString(),
                    icon: Icons.apartment_rounded,
                    color: primaryColor,
                  ),
                  const SizedBox(width: 16),
                  _buildSummaryCard(
                    context,
                    title: 'Occupancy Rate',
                    value: '${occupancyRate.toStringAsFixed(0)}%',
                    icon: Icons.pie_chart_rounded,
                    color: secondaryColor,
                  ),
                  const SizedBox(width: 16),
                  _buildSummaryCard(
                    context,
                    title: 'Total Revenue',
                    value: '\$${(totalRevenue / 1000).toStringAsFixed(1)}k',
                    icon: Icons.trending_up_rounded,
                    color: Colors.green.shade500,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            Text(
              'Recent Activity',
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: darkFontColor,
              ),
            ),
            const SizedBox(height: 16),
            // Vertical list of recent activities
            _buildActivityItem(
              icon: Icons.vpn_key_rounded,
              color: Colors.blue.shade300,
              title: 'New Lease Signed',
              subtitle: 'Apartment 3B - 5 min ago',
            ),
            _buildActivityItem(
              icon: Icons.construction_rounded,
              color: Colors.orange.shade300,
              title: 'Maintenance Request',
              subtitle: 'Unit 7A: Leaky Faucet - 1 hr ago',
            ),
            _buildActivityItem(
              icon: Icons.move_down_rounded,
              color: Colors.red.shade300,
              title: 'Move Out Scheduled',
              subtitle: 'Apartment 1C - Yesterday',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(
    BuildContext context, {
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      width: 140,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20.0),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.4),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: Colors.white.withValues(alpha: 0.9),
            child: Icon(icon, color: color, size: 22),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: Colors.white.withValues(alpha: 0.9),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActivityItem({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF333333),
                  ),
                ),
                Text(
                  subtitle,
                  style: GoogleFonts.inter(color: Colors.grey.shade500),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios_rounded,
            color: Colors.grey,
            size: 16,
          ),
        ],
      ),
    );
  }
}
