class Property {
  final String id;
  final String name;
  final String address;
  final String ownerName;
  final String mobileNumber;
  final String? email;
  final double electricityRate;
  final double waterCharges;
  final double wifiCharges;
  final int billGenerationDay;

  const Property({
    required this.id,
    required this.name,
    required this.address,
    required this.ownerName,
    required this.mobileNumber,
    this.email,
    required this.electricityRate,
    required this.waterCharges,
    required this.wifiCharges,
    required this.billGenerationDay,
  });
}
