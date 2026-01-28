import 'package:myapp/tenants/tenant.dart'; // Keep if Tenant is still used elsewhere, though not in Room itself now.

// Removed enum RentCalculationMethod as it's no longer used in the simplified Room class.

class Room {
  final String id;
  final String placeId; // New field for foreign key to PLACE_TABLE
  final String name; // Corresponds to room_name in DB
  final double rent; // Corresponds to rent_amount in DB

  Room({
    required this.id,
    required this.placeId,
    required this.name,
    required this.rent,
  });

  // Method to convert a Room object to a Map for database insertion
  Map<String, dynamic> toDatabaseMap() {
    return {
      // 'id' is typically auto-incremented by the database, so we don't include it for insertion.
      // If updating, you would include it.
      'place_id': placeId,
      'room_name': name,
      'rent_amount': rent,
    };
  }

  // Factory constructor to create a Room object from a database Map
  factory Room.fromDatabaseMap(Map<String, dynamic> map) {
    return Room(
      id: map['id'].toString(), // Convert INTEGER from DB to String
      placeId: map['place_id'].toString(), // Convert INTEGER from DB to String
      name: map['room_name'] as String,
      rent: map['rent_amount'] as double,
    );
  }

  // Removed copyWith method as requested.
}