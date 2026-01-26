import 'package:myapp/rooms/room.dart';
import 'package:myapp/tenants/tenant.dart';

class Receipt {
  final String billNumber;
  final DateTime date;
  final Room room;
  final Tenant? tenant;
  final double oldBalance;
  final double rent;
  final double electricityCharges;
  final double waterCharges;
  final double wifiCharges;
  final double houseCleaning;
  final double grandTotal;
  final double paidAmount;
  final double balanceDue;

  const Receipt({
    required this.billNumber,
    required this.date,
    required this.room,
    this.tenant,
    required this.oldBalance,
    required this.rent,
    required this.electricityCharges,
    required this.waterCharges,
    required this.wifiCharges,
    required this.houseCleaning,
    required this.grandTotal,
    required this.paidAmount,
    required this.balanceDue,
  });
}
