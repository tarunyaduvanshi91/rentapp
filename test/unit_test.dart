import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/rooms/room.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqflite_common/sqlite_api.dart';

void main() {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  test('Room can be instantiated', () {
    final room = Room(
      id: '1',
      placeId: '1', // Added placeId
      name: 'Test Room',
      rent: 1000,
    );

    expect(room.id, '1');
    expect(room.placeId, '1'); // Added expect for placeId
    expect(room.name, 'Test Room');
    expect(room.rent, 1000);
  });
}