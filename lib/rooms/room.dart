import 'package:myapp/rooms/payment_status.dart';

class Room {
  final String id;
  final String roomNumber;
  final String floor;
  final String tenantName;
  final String rentStatus;
  final double rentAmount;

  const Room({
    required this.id,
    required this.roomNumber,
    required this.floor,
    required this.tenantName,
    required this.rentStatus,
    required this.rentAmount,
  });

  // This will be replaced with a more sophisticated
  // logic that considers the monthly rent cycle
  PaymentStatus get paymentStatus {
    return PaymentStatus.notPaid;
  }
}
