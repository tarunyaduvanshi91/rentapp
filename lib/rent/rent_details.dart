class RentDetails {
  final String id;
  final String roomId;
  final int month;
  final int year;
  final int oldReading;
  final int? newReading;
  final double paidAmount;

  RentDetails({
    required this.id,
    required this.roomId,
    required this.month,
    required this.year,
    required this.oldReading,
    this.newReading,
    required this.paidAmount,
  });
}
