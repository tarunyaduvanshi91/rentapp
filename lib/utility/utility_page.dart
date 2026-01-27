import 'package:flutter/material.dart';

class UtilityPage extends StatefulWidget {
  const UtilityPage({super.key});

  @override
  State<UtilityPage> createState() => _UtilityPageState();
}

class _UtilityPageState extends State<UtilityPage> {
  bool _raroest = false;
  bool _uttity = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Place Logs'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildLogToggle('Raroest', 'Offline Nools', _raroest, (value) {
              setState(() {
                _raroest = value;
              });
            }),
            _buildLogToggle('Uttity', 'Offline Nools', _uttity, (value) {
              setState(() {
                _uttity = value;
              });
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildLogToggle(String title, String subtitle, bool value, ValueChanged<bool> onChanged) {
    return Card(
      child: SwitchListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        value: value,
        onChanged: onChanged,
      ),
    );
  }
}
