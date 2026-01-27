import 'package:flutter/material.dart';

class RentDetails extends StatelessWidget {
  const RentDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rent Details'),
      ),
      body: const Center(
        child: Text('Rent Details Page'),
      ),
    );
  }
}
