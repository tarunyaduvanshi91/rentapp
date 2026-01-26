
import 'dart:io';

import 'package:myapp/receipts/receipt.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;

Future<String> generatePdf(Receipt receipt) async {
  final pdf = pw.Document();

  pdf.addPage(
    pw.Page(
      build: (pw.Context context) {
        return pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text('Receipt', style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 20),
            pw.Text('Bill Number: ${receipt.billNumber}'),
            pw.Text('Date: ${receipt.date.toLocal()}'.split(' ')[0]),
            pw.SizedBox(height: 20),
            pw.Text('Room: ${receipt.room.name}'),
            pw.Text('Tenant: ${receipt.tenant?.name ?? 'No Tenant'}'),
            pw.SizedBox(height: 20),
            pw.Table.fromTextArray(
              context: context,
              data: <List<String>>[
                <String>['Description', 'Amount'],
                <String>['Old Balance', receipt.oldBalance.toStringAsFixed(2)],
                <String>['Rent', receipt.rent.toStringAsFixed(2)],
                <String>['Electricity', receipt.electricityCharges.toStringAsFixed(2)],
                <String>['Water', receipt.waterCharges.toStringAsFixed(2)],
                <String>['WiFi', receipt.wifiCharges.toStringAsFixed(2)],
                <String>['House Cleaning', receipt.houseCleaning.toStringAsFixed(2)],
                <String>['Grand Total', receipt.grandTotal.toStringAsFixed(2)],
                <String>['Paid Amount', receipt.paidAmount.toStringAsFixed(2)],
                <String>['Balance Due', receipt.balanceDue.toStringAsFixed(2)],
              ],
            ),
          ],
        );
      },
    ),
  );

  final output = await getTemporaryDirectory();
  final file = File('${output.path}/receipt.pdf');
  await file.writeAsBytes(await pdf.save());
  return file.path;
}
