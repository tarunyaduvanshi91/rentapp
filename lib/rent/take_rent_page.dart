import 'package:flutter/material.dart';
import 'package:myapp/style.dart';

class TakeRentPage extends StatefulWidget {
  const TakeRentPage({super.key});

  @override
  State<TakeRentPage> createState() => _TakeRentPageState();
}

class _TakeRentPageState extends State<TakeRentPage> {
  final _formKey = GlobalKey<FormState>();
  int? _newReading;
  double? _paidAmount;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Take Rent', style: kAppBarTitleTextStyle),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: kInputDecoration('New Reading'),
                keyboardType: TextInputType.number,
                onSaved: (value) {
                  _newReading = int.tryParse(value ?? '');
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: kInputDecoration('Paid Amount'),
                keyboardType: TextInputType.number,
                onSaved: (value) {
                  _paidAmount = double.tryParse(value ?? '');
                },
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    // TODO: Implement rent calculation and saving
                  }
                },
                child: const Text('Take Rent'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
