
import 'package:myapp/rooms/room.dart';

class Receipt {
  final Room room;
  final double paidAmount;
  final DateTime paymentDate;

  Receipt({
    required this.room,
    required this.paidAmount,
    required this.paymentDate,
  });
}
