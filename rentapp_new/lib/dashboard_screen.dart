import 'package:flutter/material.dart';
import 'property.dart'; // Assuming property.dart is in the same directory

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // --- CALCULATE STATISTICS ---
    final int totalProperties = dummyProperties.length;
    // For demonstration, let's assume some properties are occupied.
    // In a real app, this would come from the property data.
    final int occupiedProperties = 2;
    final int availableProperties = totalProperties - occupiedProperties;
    final double occupancyRate = totalProperties > 0
        ? (occupiedProperties / totalProperties)
        : 0;
    final double averageRent = totalProperties > 0
        ? dummyProperties.map((p) => p.price).reduce((a, b) => a + b) /
              totalProperties
        : 0;
    final double totalIncome =
        occupiedProperties * averageRent; // Simplified calculation

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Dashboard Overview',
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24.0),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16.0,
              mainAxisSpacing: 16.0,
              children: [
                _buildStatCard(
                  context,
                  title: 'Total Properties',
                  value: totalProperties.toString(),
                  icon: Icons.business_rounded,
                  color: Colors.blue.shade400,
                ),
                _buildStatCard(
                  context,
                  title: 'Available',
                  value: availableProperties.toString(),
                  icon: Icons.event_available_rounded,
                  color: Colors.green.shade400,
                ),
                _buildStatCard(
                  context,
                  title: 'Occupied',
                  value: occupiedProperties.toString(),
                  icon: Icons.people_alt_rounded,
                  color: Colors.orange.shade400,
                ),
                _buildStatCard(
                  context,
                  title: 'Avg. Rent',
                  value: '\$${averageRent.toStringAsFixed(0)}',
                  icon: Icons.attach_money_rounded,
                  color: Colors.purple.shade400,
                ),
              ],
            ),
            const SizedBox(height: 24.0),
            _buildOccupancyChart(context, occupancyRate, totalIncome),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context, {
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      elevation: 4.0,
      shadowColor: Colors.black.withValues(alpha: 0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: color.withValues(alpha: 0.2),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 12.0),
            Text(
              value,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4.0),
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.grey.shade600),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOccupancyChart(
    BuildContext context,
    double occupancyRate,
    double totalIncome,
  ) {
    return Card(
      elevation: 4.0,
      shadowColor: Colors.black.withValues(alpha: 0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          children: [
            SizedBox(
              width: 100,
              height: 100,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CircularProgressIndicator(
                    value: occupancyRate,
                    strokeWidth: 8.0,
                    backgroundColor: Colors.grey.shade300,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  Center(
                    child: Text(
                      '${(occupancyRate * 100).toStringAsFixed(0)}%',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 20.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Occupancy Rate',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    'Estimated Monthly Income:',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey.shade600,
                    ),
                  ),
                  Text(
                    '\$${totalIncome.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.green.shade700,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
