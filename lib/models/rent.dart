
class Rent {
  final String id;
  final double amount;
  final DateTime date;
  final String roomId;
  final String tenantId;

  Rent({
    required this.id,
    required this.amount,
    required this.date,
    required this.roomId,
    required this.tenantId,
  });
}
