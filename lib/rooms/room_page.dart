import 'package:flutter/material.dart';
import 'package:myapp/properties/property.dart';
import 'package:myapp/rooms/room_list_page.dart';
import 'package:myapp/stats/stats_page.dart';
import 'package:myapp/style.dart';
import 'package:myapp/utility/utility_page.dart';

class RoomPage extends StatefulWidget {
  final Property property;

  const RoomPage({super.key, required this.property});

  @override
  State<RoomPage> createState() => _RoomPageState();
}

class _RoomPageState extends State<RoomPage> {
  int _selectedIndex = 0;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = <Widget>[
      RoomListPage(property: widget.property),
      const StatsPage(),
      const UtilityPage(),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.property.name, style: kTitleTextStyle),
            Text(widget.property.address,
                style: kSubtitleTextStyle.copyWith(
                    fontSize: 14, color: kLightGreyColor)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
          ),
        ],
      ),
      body: _pages.elementAt(_selectedIndex),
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
        currentIndex: _selectedIndex,
        selectedItemColor: kPrimaryColor,
        onTap: _onItemTapped,
      ),
    );
  }
}
