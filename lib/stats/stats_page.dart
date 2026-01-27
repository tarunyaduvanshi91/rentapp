import 'package:flutter/material.dart';

class StatsPage extends StatelessWidget {
  const StatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildStatsCard('Total Rent', '+24,500', Colors.blue),
            _buildStatsCard('Collected', '+16,000', Colors.green),
            _buildStatsCard('Due Amount', '+6,500', Colors.red),
            const Spacer(),
            _buildCompletionRing(),
            const Spacer(),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsCard(String title, String amount, Color color) {
    return Card(
      child: ListTile(
        title: Text(title),
        trailing: Text(amount, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 18)),
      ),
    );
  }

  Widget _buildCompletionRing() {
    return const SizedBox(
      width: 200,
      height: 200,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 200,
            height: 200,
            child: CircularProgressIndicator(
              value: 0.75,
              strokeWidth: 10,
              backgroundColor: Colors.grey,
            ),
          ),
          Text('75%', style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
