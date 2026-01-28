class Property {
  final String id;
  final String name;
  final String address;
  final String createdAt; // Added for database mapping

  Property({
    required this.id,
    required this.name,
    required this.address,
    required this.createdAt, // Added for database mapping
  });

  // Factory constructor to create a Property from a database map
  factory Property.fromDatabaseMap(Map<String, dynamic> map) {
    return Property(
      id: map['id'].toString(), // SQLite IDs are typically integers
      name: map['place_name'] as String,
      address: map['address'] as String,
      createdAt: map['created_at'] as String,
    );
  }

  // Method to convert a Property object to a map suitable for database insertion
  Map<String, dynamic> toDatabaseMap() {
    return {
      'place_name': name,
      'address': address,
      'created_at': createdAt,
    };
  }
}