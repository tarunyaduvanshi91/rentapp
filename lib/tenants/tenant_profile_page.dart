import 'package:flutter/material.dart';
import 'package:myapp/tenants/tenant.dart';

class TenantProfilePage extends StatelessWidget {
  final Tenant tenant;

  const TenantProfilePage({super.key, required this.tenant});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(tenant.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Name: ${tenant.name}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text('Phone: ${tenant.phoneNumber}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text('Email: ${tenant.email}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            const Text('ID Proofs:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ...tenant.idProof.map((proof) => Text('${proof.type.toString().split('.').last}: ${proof.value}')),
          ],
        ),
      ),
    );
  }
}
