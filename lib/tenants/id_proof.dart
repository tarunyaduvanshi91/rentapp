enum IdProofType {
  aadhar,
  pan,
  drivingLicense,
}

class IdProof {
  final IdProofType type;
  final String value;

  IdProof({required this.type, required this.value});
}
