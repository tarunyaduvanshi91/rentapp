import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/models/room.dart';
import 'package:myapp/providers/room_provider.dart';
import 'package:myapp/rooms/add_room_page.dart';
import 'package:myapp/rooms/room_detail_page.dart';
import 'package:provider/provider.dart';

class RoomListPage extends StatelessWidget {
  final String placeId;

  const RoomListPage({super.key, required this.placeId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rooms'),
      ),
      body: Consumer<RoomProvider>(
        builder: (context, roomProvider, child) {
          final roomsForPlace = roomProvider.rooms
              .where((room) =>
                  room.placeName?.trim().toLowerCase() ==
                  placeId.trim().toLowerCase())
              .toList();

          if (roomsForPlace.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'No rooms added for this place yet.',
                    style: GoogleFonts.poppins(
                        fontSize: 16, color: Colors.grey[700]),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AddRoomPage(placeId: placeId),
                        ),
                      );
                    },
                    child: const Text('Add Room'),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            itemCount: roomsForPlace.length,
            itemBuilder: (context, index) {
              final Room room = roomsForPlace[index];
              return Card(
                margin:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  title: Text(room.roomNo ?? 'No Name'),
                  trailing: Text('₹${room.roomRent ?? 0}'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RoomDetailPage(room: room),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddRoomPage(placeId: placeId),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
