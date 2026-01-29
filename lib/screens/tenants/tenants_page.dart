import 'package:flutter/material.dart';
import 'package:myapp/providers/tenant_provider.dart';
import 'package:myapp/screens/tenants/add_tenant_page.dart';
import 'package:provider/provider.dart';
import 'package:myapp/models/tenant.dart';

class TenantsPage extends StatelessWidget {
  const TenantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tenants'),
      ),
      body: Consumer<TenantProvider>(
        builder: (context, provider, child) {
          if (provider.tenants.isEmpty) {
            return const Center(
              child: Text('No tenants yet. Add one!'),
            );
          }
          return ListView.builder(
            itemCount: provider.tenants.length,
            itemBuilder: (context, index) {
              final tenant = provider.tenants[index];
              return ListTile(
                title: Text(tenant.name ?? 'N/A'),
                subtitle: Text(tenant.tenantEmailId ?? 'N/A'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    if (tenant.tenantId != null) {
                      provider.deleteTenant(tenant.tenantId!);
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
            MaterialPageRoute(builder: (context) => const AddTenantPage()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
