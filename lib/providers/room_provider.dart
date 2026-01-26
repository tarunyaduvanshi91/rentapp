import 'package:flutter/material.dart';
import 'package:myapp/rooms/room.dart';
import 'package:myapp/tenants/tenant.dart';

class RoomProvider with ChangeNotifier {
  final List<Room> _rooms = const [
    Room(
        id: '1',
        name: 'R1',
        type: '1 BHK',
        rent: 4150,
        tenant: Tenant(
            id: '1',
            name: 'ai, Ameesha, Mr. Balve',
            mobileNumber: '1234567890')),
    Room(
        id: '2',
        name: 'R2',
        type: '1 BHK',
        rent: 4495,
        tenant: Tenant(
            id: '2', name: 'Mr. Kulveer Singh', mobileNumber: '0987654321')),
    Room(
        id: '3',
        name: 'R3',
        type: '1 RK',
        rent: 3862,
        tenant:
            Tenant(id: '3', name: '& Kanchan', mobileNumber: '1122334455')),
  ];

  List<Room> get rooms => _rooms;
}
