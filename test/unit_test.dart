import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/rooms/room.dart';

void main() {
  test('Room can be instantiated', () {
    final room = Room(
      id: '1',
      name: 'Test Room',
      rent: 1000,
      roomType: 'single',
    );

    expect(room.id, '1');
    expect(room.name, 'Test Room');
    expect(room.rent, 1000);
    expect(room.roomType, 'single');
  });
}
