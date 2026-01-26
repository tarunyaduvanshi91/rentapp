
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:myapp/rooms/room.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

Future<String> generatePdf(Room room, double paidAmount) async {
  final pdf = pw.Document();

  // Load the logo from assets
  final ByteData logoData = await rootBundle.load('assets/images/house_icon.png');
  final Uint8List logoBytes = logoData.buffer.asUint8List();
  final pw.ImageProvider logoImage = pw.MemoryImage(logoBytes);

  // Generate a dummy QR code
  final qrString = 'Room: ${room.roomNumber}\nTenant: ${room.tenantName}\nAmount: $paidAmount';

  const PdfColor greenOpacity = PdfColor.fromInt(0x1A00FF00); // Green with low opacity

  pdf.addPage(
    pw.Page(
      build: (pw.Context context) {
        return pw.Stack(
          children: [
            // Paid Watermark
            pw.Center(
              child: pw.Transform.rotate(
                angle: -0.785, // -45 degrees
                child: pw.Text(
                  'PAID',
                  style: pw.TextStyle(
                    fontSize: 100,
                    color: greenOpacity,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
            ),
            // Main Content
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text('Property Name', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 18)),
                        pw.Text('123, Property Lane, City'),
                      ],
                    ),
                    pw.SizedBox(
                      width: 80,
                      height: 80,
                      child: pw.Image(logoImage),
                    ),
                  ],
                ),
                pw.Divider(height: 30, thickness: 2),
                pw.Text('RENT RECEIPT', style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold, letterSpacing: 2)),
                pw.SizedBox(height: 20),
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text('Bill To:', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                        pw.Text(room.tenantName),
                        pw.Text('Room: ${room.roomNumber}'),
                      ],
                    ),
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text('Receipt No: #${DateTime.now().millisecondsSinceEpoch}', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                        pw.Text('Date: ${DateTime.now().toLocal()}'.split(' ')[0]),
                      ],
                    ),
                  ],
                ),
                pw.SizedBox(height: 30),
                pw.Table.fromTextArray(
                  headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                  headerDecoration: const pw.BoxDecoration(color: PdfColors.grey300),
                  cellAlignment: pw.Alignment.centerRight,
                  cellStyle: const pw.TextStyle(fontSize: 12),
                  columnWidths: {
                    0: const pw.FlexColumnWidth(3),
                    1: const pw.FlexColumnWidth(1),
                  },
                  data: <List<String>>[
                    <String>['Description', 'Amount'],
                    <String>['Rent', '₹ ${room.rentAmount.toStringAsFixed(2)}'],
                  ],
                ),
                pw.Divider(),
                pw.Table.fromTextArray(
                  headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                  cellAlignment: pw.Alignment.centerRight,
                  columnWidths: {
                    0: const pw.FlexColumnWidth(3),
                    1: const pw.FlexColumnWidth(1),
                  },
                  data: <List<String>>[
                    <String>['Total Payable', '₹ ${room.rentAmount.toStringAsFixed(2)}'],
                    <String>['Amount Paid', '₹ ${paidAmount.toStringAsFixed(2)}'],
                    <String>['Balance Due', '₹ ${room.rentAmount - paidAmount}'],
                  ],
                ),
                pw.Spacer(),
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.end,
                  children: [
                     pw.BarcodeWidget(
                      barcode: pw.Barcode.qrCode(),
                      data: qrString,
                      width: 80,
                      height: 80,
                    ),
                    pw.SizedBox(width: 20),
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.center,
                      children: [
                         pw.Text('-------------------------'),
                        pw.SizedBox(height: 4),
                        pw.Text('Authorized Signature'),
                      ]
                    )
                  ]
                ),
                pw.SizedBox(height: 20),
                pw.Center(child: pw.Text('*** This is a computer-generated receipt ***', style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey600))),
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
