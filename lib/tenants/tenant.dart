import 'package:myapp/tenants/id_proof.dart';

class Tenant {
  final String id;
  final String name;
  final String phoneNumber;
  final String email;
  final List<IdProof> idProof;

  Tenant({
    required this.id,
    required this.name,
    required this.phoneNumber,
    required this.email,
    required this.idProof,
  });
}
