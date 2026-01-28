import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/property/property.dart';
import 'package:myapp/providers/room_provider.dart';
import 'package:myapp/rent/take_rent_page.dart';
import 'package:myapp/rooms/room.dart';
import 'package:provider/provider.dart';

enum RoomStatus { occupied, vacant, paidFully }
enum RoomType { single, double, triple }

class TakeRentRoomListPage extends StatefulWidget {
  final Property property;
  const TakeRentRoomListPage({super.key, required this.property});

  @override
  State<TakeRentRoomListPage> createState() => _TakeRentRoomListPageState();
}

class _TakeRentRoomListPageState extends State<TakeRentRoomListPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final roomProvider = Provider.of<RoomProvider>(context);
    // Filter rooms by placeId first
    final roomsForProperty = roomProvider.rooms.where((room) => room.placeId == widget.property.id).toList();

    final rooms = roomsForProperty.where((room) {
      if (_searchQuery.isEmpty) {
        return true;
      }
      final roomMatch = room.name.toLowerCase().contains(_searchQuery);
      return roomMatch;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Take Rent'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchBar(),
            Expanded(child: _buildRoomList(rooms)),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Search Rooms...',
          hintStyle: GoogleFonts.poppins(),
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: Colors.grey[200],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildRoomList(List<Room> rooms) {
    if (rooms.isEmpty) {
      return Center(
        child: Text('No rooms found.', style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey[700])),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      itemCount: rooms.length,
      itemBuilder: (context, index) {
        final room = rooms[index];
        return RoomCard(room: room);
      },
    );
  }
}

class RoomCard extends StatelessWidget {
  final Room room;

  const RoomCard({super.key, required this.room});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.symmetric(vertical: 8),
      color: Theme.of(context).cardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => TakeRentPage(room: room),
              ),
            );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    room.name,
                    style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                   Text(
                    'ID: ${room.id}', // Replaced room.roomType with room.id as a placeholder
                    style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[600]),
                  ),
                ],
              ),
               Text(
                '₹${room.rent}',
                style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green),
              ),
            ],
          ),
        ),
      ),
    );
  }
}