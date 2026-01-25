import 'package:myapp/tenants/tenant.dart';

class Bill {
  final String id;
  final Tenant tenant;
  final double previousMeterReading;
  final double currentMeterReading;
  final double electricityRate;
  final double waterCharges;
  final double wifiCharges;
  final double rentAmount;
  final DateTime billDate;

  Bill({
    required this.id,
    required this.tenant,
    required this.previousMeterReading,
    required this.currentMeterReading,
    required this.electricityRate,
    required this.waterCharges,
    required this.wifiCharges,
    required this.rentAmount,
    required this.billDate,
  });

  double get electricityPayable => (currentMeterReading - previousMeterReading) * electricityRate;
  double get totalAmount => rentAmount + electricityPayable + waterCharges + wifiCharges;
}
