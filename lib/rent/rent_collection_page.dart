
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:myapp/rooms/room.dart';
import 'package:myapp/style.dart';
import 'package:myapp/tenants/tenant.dart';

class RentCollectionPage extends StatefulWidget {
  const RentCollectionPage({super.key});

  @override
  State<RentCollectionPage> createState() => _RentCollectionPageState();
}

class _RentCollectionPageState extends State<RentCollectionPage> {
  DateTime _selectedDate = DateTime.now();
  String _selectedFilter = 'All';

  // Dummy data for rooms
  final List<Room> _rooms = [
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

  void _previousMonth() {
    setState(() {
      _selectedDate = DateTime(_selectedDate.year, _selectedDate.month - 1);
    });
  }

  void _nextMonth() {
    setState(() {
      _selectedDate = DateTime(_selectedDate.year, _selectedDate.month + 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Take Rent'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildMonthSelector(),
          _buildSearchBar(),
          _buildFilterChips(),
          Expanded(
            child: _buildRoomList(),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.room_service),
            label: 'Rooms',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.pie_chart),
            label: 'Stats',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.apps),
            label: 'Utility',
          ),
        ],
        currentIndex: 0,
        selectedItemColor: kPrimaryColor,
        onTap: (index) {
          // Handle navigation later
        },
      ),
    );
  }

  Widget _buildMonthSelector() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: _previousMonth,
          ),
          Column(
            children: [
              Text(
                DateFormat.yMMMM().format(_selectedDate),
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.arrow_forward_ios),
            onPressed: _nextMonth,
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: TextField(
        decoration: kInputDecoration('Search Rooms or Tenants...')
            .copyWith(prefixIcon: const Icon(Icons.search)),
      ),
    );
  }

  Widget _buildFilterChips() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildFilterChip('All', 3),
          _buildFilterChip('Paid Fully', 3),
          _buildFilterChip('Paid Partially', 0),
          _buildFilterChip('Not Paid', 3),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, int count) {
    final isSelected = _selectedFilter == label;
    return ChoiceChip(
      label: Text('$label: $count'),
      selected: isSelected,
      onSelected: (selected) {
        if (selected) {
          setState(() {
            _selectedFilter = label;
          });
        }
      },
      backgroundColor: isSelected ? kPrimaryColor : Colors.grey[200],
      labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black),
    );
  }

  Widget _buildRoomList() {
    return ListView.builder(
      itemCount: _rooms.length,
      itemBuilder: (context, index) {
        final room = _rooms[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          elevation: 4,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(room.name,
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                    Text(room.tenant?.name ?? 'No Tenant',
                        style: const TextStyle(fontSize: 16)),
                  ],
                ),
                const Divider(),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          const Text('Old'),
                          Text(room.rent.toStringAsFixed(0)),
                          const SizedBox(height: 8),
                          const Icon(Icons.flash_on),
                        ],
                      ),
                    ),
                    const VerticalDivider(),
                    const Expanded(
                      child: Column(
                        children: [
                          Text('New Reading'),
                          Text('Paid Amt'),
                        ],
                      ),
                    ),
                    const VerticalDivider(),
                    const Expanded(
                      child: Column(
                        children: [
                          Text('No Amt Paid'),
                        ],
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
