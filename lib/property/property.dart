class Property {
  final String id;
  final String name;
  final String address;
  final String imageUrl;
  final String rentMode;
  final String? ownerName;
  final String? mobileNo;
  final String? emailId;
  final String? website;

  Property({
    required this.id,
    required this.name,
    required this.address,
    required this.imageUrl,
    required this.rentMode,
    this.ownerName,
    this.mobileNo,
    this.emailId,
    this.website,
  });
}