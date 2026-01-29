import 'package:flutter/material.dart';
import 'package:myapp/providers/utility_provider.dart';
import 'package:myapp/screens/utilities/add_utility_page.dart';
import 'package:provider/provider.dart';
import 'package:myapp/models/utility.dart';

class UtilitiesPage extends StatelessWidget {
  const UtilitiesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Utilities'),
      ),
      body: Consumer<UtilityProvider>(
        builder: (context, provider, child) {
          if (provider.utilities.isEmpty) {
            return const Center(
              child: Text('No utilities yet. Add one!'),
            );
          }
          return ListView.builder(
            itemCount: provider.utilities.length,
            itemBuilder: (context, index) {
              final utility = provider.utilities[index];
              final usage = (utility.utilityNewReading ?? 0) - (utility.utilityOldReading ?? 0);
              return ListTile(
                title: Text(utility.placeName ?? 'N/A'),
                subtitle: Text('Usage: $usage'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    if (utility.utilityId != null) {
                      provider.deleteUtility(utility.utilityId!);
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
            MaterialPageRoute(builder: (context) => const AddUtilityPage()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
