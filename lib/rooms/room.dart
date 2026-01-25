import 'package:myapp/tenants/tenant.dart';

class Room {
  final String id;
  final String name;
  final String type;
  final double rent;
  final Tenant? tenant;

  const Room({
    required this.id,
    required this.name,
    required this.type,
    required this.rent,
    this.tenant,
  });
}
