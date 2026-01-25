import 'package:flutter/material.dart';
import 'package:myapp/bills/bill.dart';
import 'package:myapp/bills/take_rent_page.dart';
import 'package:myapp/style.dart';

class BillDetailsPage extends StatelessWidget {
  final Bill bill;

  const BillDetailsPage({super.key, required this.bill});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bill for ${bill.tenant.name}', style: kTitleTextStyle.copyWith(color: Colors.white)),
        backgroundColor: kPrimaryColor,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            _buildInfoCard(),
            const SizedBox(height: 16),
            _buildElectricityCard(),
            const SizedBox(height: 16),
            _buildChargesCard(),
            const SizedBox(height: 16),
            _buildTotalCard(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => TakeRentPage(bill: bill),
            ),
          );
        },
        label: const Text('Take Rent'),
        icon: const Icon(Icons.payment),
        backgroundColor: kPrimaryColor,
        foregroundColor: Colors.white,
      ),
    );
  }

  Widget _buildInfoCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Bill Details', style: kSubheadingTextStyle),
            const Divider(),
            _buildBillRow(
                'Bill Date', bill.billDate.toLocal().toString().split(' ')[0]),
            _buildBillRow('Room Rent', '₹${bill.rentAmount.toStringAsFixed(2)}'),
          ],
        ),
      ),
    );
  }

  Widget _buildElectricityCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Electricity', style: kSubheadingTextStyle),
            const Divider(),
            _buildBillRow(
                'Current Reading', bill.currentMeterReading.toString()),
            _buildBillRow(
                'Previous Reading', bill.previousMeterReading.toString()),
            _buildBillRow(
                'Units Consumed',
                (bill.currentMeterReading - bill.previousMeterReading)
                    .toStringAsFixed(2)),
            _buildBillRow(
                'Rate', '₹${bill.electricityRate.toStringAsFixed(2)} per unit'),
            _buildBillRow('Electricity Payable',
                '₹${bill.electricityPayable.toStringAsFixed(2)}'),
          ],
        ),
      ),
    );
  }

  Widget _buildChargesCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Other Charges', style: kSubheadingTextStyle),
            const Divider(),
            _buildBillRow(
                'Water Charges', '₹${bill.waterCharges.toStringAsFixed(2)}'),
            _buildBillRow(
                'Wi-Fi Charges', '₹${bill.wifiCharges.toStringAsFixed(2)}'),
          ],
        ),
      ),
    );
  }

  Widget _buildTotalCard() {
    return Card(
      elevation: 4,
      color: kPrimaryLightColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _buildTotalSection(
            'Total Amount', '₹${bill.totalAmount.toStringAsFixed(2)}'),
      ),
    );
  }

  Widget _buildBillRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(title, style: kBodyTextStyle), Text(value, style: kBodyTextStyle)],
      ),
    );
  }

  Widget _buildTotalSection(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: kTitleTextStyle),
        Text(value, style: kTitleTextStyle.copyWith(color: kPrimaryColor)),
      ],
    );
  }
}
