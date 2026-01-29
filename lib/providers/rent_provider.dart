import 'package:flutter/foundation.dart';
import 'package:myapp/models/rent.dart';

class RentProvider with ChangeNotifier {
  final List<Rent> _rents = [];

  List<Rent> get rents => _rents;

  void addRent(Rent rent) {
    _rents.add(rent);
    notifyListeners();
  }

  void deleteRent(String id) {
    _rents.removeWhere((rent) => rent.id == id);
    notifyListeners();
  }
}
