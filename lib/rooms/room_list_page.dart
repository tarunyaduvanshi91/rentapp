import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:myapp/properties/property.dart';
import 'package:myapp/providers/room_provider.dart';
import 'package:myapp/receipts/receipt.dart';
import 'package:myapp/receipts/receipt_page.dart';
import 'package:myapp/rooms/payment_status.dart';
import 'package:myapp/rooms/room.dart';
import 'package:myapp/style.dart';
import 'package:provider/provider.dart';

class RoomListPage extends StatefulWidget {
  final Property property;

  const RoomListPage({super.key, required this.property});

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RentCalculation {
  final double units;
  final double electricityAmount;
  final double grandTotal;

  const _RentCalculation({
    required this.units,
    required this.electricityAmount,
    required this.grandTotal,
  });
}

class _RoomListPageState extends State<RoomListPage> {
  DateTime _selectedDate = DateTime.now();
  PaymentStatus? _selectedStatus;
  String _searchQuery = '';
  String? _expandedRoomId;
  final _searchController = TextEditingController();
  final _newReadingController = TextEditingController();
  final _paidAmountController = TextEditingController();
  _RentCalculation? _rentCalculation;
  double? _balanceDue;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text;
      });
    });
    _newReadingController.addListener(_calculateRent);
    _paidAmountController.addListener(_calculateBalance);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _newReadingController.removeListener(_calculateRent);
    _paidAmountController.removeListener(_calculateBalance);
    _newReadingController.dispose();
    _paidAmountController.dispose();
    super.dispose();
  }

  void _calculateRent() {
    final roomProvider = Provider.of<RoomProvider>(context, listen: false);
    final newReading = double.tryParse(_newReadingController.text) ?? 0;
    final room = roomProvider.rooms.firstWhere((room) => room.id == _expandedRoomId);
    final previousReading = 0.0; // Replace with actual previous reading
    final units = newReading - previousReading;
    final electricityAmount = units * widget.property.electricityRate;
    final grandTotal = room.rent +
        electricityAmount +
        widget.property.waterCharges +
        widget.property.wifiCharges;

    setState(() {
      _rentCalculation = _RentCalculation(
        units: units,
        electricityAmount: electricityAmount,
        grandTotal: grandTotal,
      );
    });
    _calculateBalance();
  }

  void _calculateBalance() {
    final grandTotal = _rentCalculation?.grandTotal ?? 0;
    final paidAmount = double.tryParse(_paidAmountController.text) ?? 0;
    setState(() {
      _balanceDue = grandTotal - paidAmount;
    });
  }

  void _goToPreviousMonth() {
    setState(() {
      _selectedDate = DateTime(_selectedDate.year, _selectedDate.month - 1);
    });
  }

  void _goToNextMonth() {
    setState(() {
      _selectedDate = DateTime(_selectedDate.year, _selectedDate.month + 1);
    });
  }

  int _getRoomCount(PaymentStatus? status, List<Room> rooms) {
    if (status == null) {
      return rooms.length;
    }
    return rooms.where((room) => room.paymentStatus == status).length;
  }

  @override
  Widget build(BuildContext context) {
    final roomProvider = Provider.of<RoomProvider>(context);
    var rooms = roomProvider.rooms;

    if (_searchQuery.isNotEmpty) {
      rooms = rooms
          .where((room) =>
              room.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              (room.tenant?.name ?? '')
                  .toLowerCase()
                  .contains(_searchQuery.toLowerCase()))
          .toList();
    }

    return Column(
      children: [
        _buildMonthSelector(),
        _buildSearchBar(),
        _buildFilterChips(rooms),
        Expanded(
          child: _buildRoomList(rooms),
        ),
      ],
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
            onPressed: _goToPreviousMonth,
          ),
          Column(
            children: [
              Text(
                DateFormat('MMMM').format(_selectedDate),
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Text(
                DateFormat.y().format(_selectedDate),
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.arrow_forward_ios),
            onPressed: _goToNextMonth,
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: TextField(
        controller: _searchController,
        decoration: kInputDecoration('Search Rooms or Tenants...')
            .copyWith(prefixIcon: const Icon(Icons.search)),
      ),
    );
  }

  Widget _buildFilterChips(List<Room> rooms) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildFilterChip('All', null, rooms),
          _buildFilterChip('Paid Fully', PaymentStatus.paidFully, rooms),
          _buildFilterChip('Paid Partially', PaymentStatus.paidPartially, rooms),
          _buildFilterChip('Not Paid', PaymentStatus.notPaid, rooms),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, PaymentStatus? status, List<Room> rooms) {
    final isSelected = _selectedStatus == status;
    final count = _getRoomCount(status, rooms);
    return ChoiceChip(
      label: Text('$label: $count'),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _selectedStatus = selected ? status : null;
        });
      },
      backgroundColor: isSelected ? kPrimaryColor : Colors.grey[200],
      labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black),
    );
  }

  Widget _buildRoomList(List<Room> rooms) {
    final filteredRooms = _selectedStatus == null
        ? rooms
        : rooms.where((room) => room.paymentStatus == _selectedStatus).toList();

    return ListView.builder(
      itemCount: filteredRooms.length,
      itemBuilder: (context, index) {
        final room = filteredRooms[index];
        final isExpanded = _expandedRoomId == room.id;

        return Column(
          children: [
            InkWell(
              onTap: () {
                setState(() {
                  _expandedRoomId = isExpanded ? null : room.id;
                  if (isExpanded) {
                    _rentCalculation = null;
                    _newReadingController.clear();
                    _paidAmountController.clear();
                  }
                });
              },
              child: Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                elevation: 4,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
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
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold)),
                          Text(room.tenant?.name ?? 'No Tenant',
                              style: const TextStyle(fontSize: 16)),
                        ],
                      ),
                      const Divider(),
                      IntrinsicHeight(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Expanded(
                              flex: 2,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Old :'),
                                  Text(room.rent.toStringAsFixed(0),
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16)),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: const [
                                      Icon(Icons.flash_on,
                                          color: Colors.orange),
                                      Text("New Reading")
                                    ],
                                  )
                                ],
                              ),
                            ),
                            const VerticalDivider(),
                            Expanded(
                              flex: 3,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Paid Amt'),
                                  const SizedBox(height: 8),
                                  Text(
                                    '-', // Placeholder for paid amount
                                    style: TextStyle(
                                        color: _getPaymentStatusColor(
                                            room.paymentStatus),
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
            if (isExpanded)
              Card(
                margin:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                elevation: 4,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('New Reading'),
                          SizedBox(
                            width: 100,
                            child: TextField(
                              controller: _newReadingController,
                              keyboardType: TextInputType.number,
                              decoration:
                                  const InputDecoration(border: OutlineInputBorder()),
                            ),
                          ),
                        ],
                      ),
                      const Divider(),
                      _buildCalculationRow(
                          'Units',
                          _rentCalculation?.units.toStringAsFixed(2) ?? '-'),
                      _buildCalculationRow(
                          'Elec. Amt',
                          _rentCalculation?.electricityAmount.toStringAsFixed(2) ??
                              '-'),
                      const Divider(),
                      _buildCalculationRow('Old Balance', '0'),
                      _buildCalculationRow('Rent', room.rent.toStringAsFixed(0)),
                      _buildCalculationRow(
                          'Water Bill', widget.property.waterCharges.toStringAsFixed(0)),
                      _buildCalculationRow(
                          'Internet', widget.property.wifiCharges.toStringAsFixed(0)),
                      _buildCalculationRow('House Cleaning', '100'),
                      const Divider(),
                      _buildCalculationRow(
                          'Grand Total',
                          _rentCalculation?.grandTotal.toStringAsFixed(2) ?? '-',
                          isBold: true),
                      const Divider(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Paid Amount'),
                          SizedBox(
                            width: 100,
                            child: TextField(
                              controller: _paidAmountController,
                              keyboardType: TextInputType.number,
                              decoration:
                                  const InputDecoration(border: OutlineInputBorder()),
                            ),
                          ),
                        ],
                      ),
                      const Divider(),
                      _buildCalculationRow(
                          'Balance Due', _balanceDue?.toStringAsFixed(2) ?? '-',
                          isBold: true),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          final receipt = Receipt(
                            billNumber: 'BILL-001',
                            date: DateTime.now(),
                            room: room,
                            tenant: room.tenant,
                            oldBalance: 0,
                            rent: room.rent,
                            electricityCharges: _rentCalculation?.electricityAmount ?? 0,
                            waterCharges: widget.property.waterCharges,
                            wifiCharges: widget.property.wifiCharges,
                            houseCleaning: 100,
                            grandTotal: _rentCalculation?.grandTotal ?? 0,
                            paidAmount: double.tryParse(_paidAmountController.text) ?? 0,
                            balanceDue: _balanceDue ?? 0,
                          );
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ReceiptPage(receipt: receipt),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kPrimaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text('Generate Receipt', style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildCalculationRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
          Text(value, style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }

  Color _getPaymentStatusColor(PaymentStatus status) {
    switch (status) {
      case PaymentStatus.paidFully:
        return Colors.green;
      case PaymentStatus.paidPartially:
        return Colors.orange;
      case PaymentStatus.notPaid:
        return Colors.red;
    }
  }
}
