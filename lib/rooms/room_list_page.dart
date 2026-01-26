
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/properties/property.dart';
import 'package:myapp/rent/take_rent_page.dart';

enum RoomStatus { Occupied, Vacant, PaidFully }
enum RoomType { Single, Double, Triple }

class Room {
  final String id;
  final String name;
  final String? tenantName;
  final RoomStatus status;
  final RoomType type;
  final double rent;

  Room({
    required this.id,
    required this.name,
    this.tenantName,
    required this.status,
    required this.type,
    required this.rent,
  });
}

class RoomListPage extends StatefulWidget {
  final Property property;

  const RoomListPage({super.key, required this.property});

  @override
  _RoomListPageState createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  // Dummy data
  final List<Room> _rooms = [
    Room(id: '1', name: 'Room 101', tenantName: 'Rahul', status: RoomStatus.Occupied, type: RoomType.Single, rent: 8000),
    Room(id: '2', name: 'Room 102', tenantName: 'Sneha', status: RoomStatus.Vacant, type: RoomType.Double, rent: 12000),
    Room(id: '3', name: 'Room 103', tenantName: 'Amit', status: RoomStatus.PaidFully, type: RoomType.Single, rent: 8500),
  ];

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

  List<Room> get _filteredRooms {
    if (_searchQuery.isEmpty) {
      return _rooms;
    }
    return _rooms.where((room) {
      final roomMatch = room.name.toLowerCase().contains(_searchQuery);
      final tenantMatch = room.tenantName?.toLowerCase().contains(_searchQuery) ?? false;
      return roomMatch || tenantMatch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Text(
                    'Take Rent',
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            _buildSearchBar(),
            _buildPropertyInfo(),
            Expanded(child: _buildRoomList()),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Search Rooms or Tenants...',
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

  Widget _buildPropertyInfo() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Text(
            widget.property.name,
            style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.deepPurple.shade100,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              widget.property.address,
              style: GoogleFonts.poppins(color: Colors.deepPurple.shade800, fontWeight: FontWeight.w600),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildRoomList() {
    final rooms = _filteredRooms;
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
          if (room.status != RoomStatus.Vacant) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const TakeRentPage(),
              ),
            );
          }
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
                  const SizedBox(height: 6),
                  if (room.tenantName != null)
                    Row(
                      children: [
                        Icon(Icons.person, size: 16, color: Colors.grey[600]),
                        const SizedBox(width: 6),
                        Text(
                          room.tenantName!,
                          style: GoogleFonts.poppins(fontSize: 15, color: Colors.black54),
                        ),
                      ],
                    ),
                ],
              ),
              RoomStatusChip(status: room.status),
            ],
          ),
        ),
      ),
    );
  }
}

class RoomStatusChip extends StatelessWidget {
  final RoomStatus status;

  const RoomStatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color textColor;
    String text;

    switch (status) {
      case RoomStatus.Occupied:
        backgroundColor = const Color(0xFFFFF8E1); // Light Orange
        textColor = const Color(0xFFFFA000); // Dark Orange
        text = 'Occupied';
        break;
      case RoomStatus.Vacant:
        backgroundColor = const Color(0xFFE8F5E9); // Light Green
        textColor = const Color(0xFF388E3C); // Dark Green
        text = 'Vacant';
        break;
      case RoomStatus.PaidFully:
        backgroundColor = const Color(0xFFF3E5F5); // Light Purple
        textColor = const Color(0xFF8E24AA); // Dark Purple
        text = 'Paid Fully';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: textColor, fontSize: 12),
      ),
    );
  }
}
