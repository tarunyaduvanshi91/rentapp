import 'package:flutter/material.dart';
import 'package:myapp/tenants/add_tenant_page.dart';
import 'package:myapp/tenants/tenant.dart';
import 'package:myapp/tenants/tenant_profile_page.dart';

class TenantListPage extends StatefulWidget {
  const TenantListPage({super.key});

  @override
  TenantListPageState createState() => TenantListPageState();
}

class TenantListPageState extends State<TenantListPage> {
  final List<Tenant> tenants = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tenants'),
      ),
      body: ListView.builder(
        itemCount: tenants.length,
        itemBuilder: (context, index) {
          final tenant = tenants[index];
          return ListTile(
            title: Text(tenant.name),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => TenantProfilePage(tenant: tenant),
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
            MaterialPageRoute(
              builder: (context) => AddTenantPage(
                onAdd: (newTenant) {
                  setState(() {
                    tenants.add(newTenant);
                  });
                },
              ),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
