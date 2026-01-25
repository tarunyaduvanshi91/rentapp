import 'package:myapp/properties/property.dart';
import 'package:myapp/rent/rent_details.dart';
import 'package:myapp/rooms/room.dart';
import 'package:myapp/tenants/tenant.dart';

class DataProvider {
  static final DataProvider _instance = DataProvider._internal();

  factory DataProvider() {
    return _instance;
  }

  DataProvider._internal();

  final List<Property> _properties = [
    Property(id: '1', name: 'Baagwaan Vihar', address: '44, baagwaan vihar'),
    Property(id: '2', name: 'Krishna Vihar', address: '12, krishna vihar'),
  ];

  final List<Room> _rooms = [
    Room(
      id: '1',
      name: 'R1',
      type: '1 BHK',
      rent: 5500,
      tenant: Tenant(id: '1', name: 'Miss Batto Bai, Amees...', mobileNumber: '1234567890'),
    ),
    Room(
      id: '2',
      name: 'R2',
      type: '1 BHK',
      rent: 6500,
      tenant: Tenant(id: '2', name: 'Mr. Kulveer Singh', mobileNumber: '0987654321'),
    ),
    Room(
      id: '3',
      name: 'R3',
      type: '1 RK',
      rent: 5500,
      tenant: Tenant(id: '3', name: 'Miss Suman & Kanchan', mobileNumber: '1122334455'),
    ),
  ];

  final List<RentDetails> _rentDetails = [
    RentDetails(id: '1', roomId: '1', month: 12, year: 2025, oldReading: 4125, newReading: 4150, paidAmount: 5750),
    RentDetails(id: '2', roomId: '2', month: 12, year: 2025, oldReading: 4410, newReading: 4495, paidAmount: 7350),
  ];

  List<Property> getProperties() => _properties;

  List<Room> getRooms() => _rooms;

  List<RentDetails> getRentDetails() => _rentDetails;
}
