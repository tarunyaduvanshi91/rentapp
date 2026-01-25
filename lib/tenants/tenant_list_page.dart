import 'package:flutter/material.dart';
import 'package:myapp/style.dart';

class TenantListPage extends StatelessWidget {
  const TenantListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tenants', style: kAppBarTitleTextStyle),
        centerTitle: true,
      ),
      body: const Center(
        child: Text('Tenants Page'),
      ),
    );
  }
}
