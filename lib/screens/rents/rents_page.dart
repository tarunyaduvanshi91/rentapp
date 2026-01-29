import 'package:flutter/material.dart';
import 'package:myapp/providers/rent_provider.dart';
import 'package:myapp/screens/rents/add_rent_page.dart';
import 'package:provider/provider.dart';

class RentsPage extends StatelessWidget {
  const RentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rents'),
      ),
      body: Consumer<RentProvider>(
        builder: (context, provider, child) {
          if (provider.rents.isEmpty) {
            return const Center(
              child: Text('No rents yet. Add one!'),
            );
          }
          return ListView.builder(
            itemCount: provider.rents.length,
            itemBuilder: (context, index) {
              final rent = provider.rents[index];
              return ListTile(
                title: Text('Room: ${rent.roomId}'),
                subtitle: Text('Tenant: ${rent.tenantId} - ₹${rent.amount}'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    provider.deleteRent(rent.id);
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
            MaterialPageRoute(builder: (context) => const AddRentPage()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
