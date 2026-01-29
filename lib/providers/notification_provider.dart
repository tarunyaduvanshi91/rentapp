import 'package:flutter/material.dart' as material;
import 'package:myapp/models/notification.dart';

class NotificationProvider with material.ChangeNotifier {
  final List<Notification> _notifications = [];

  List<Notification> get notifications => _notifications;

  void addNotification(Notification notification) {
    _notifications.add(notification);
    notifyListeners();
  }

  void deleteNotification(String id) {
    final intId = int.tryParse(id);
    if (intId != null) {
      _notifications.removeWhere((notification) => notification.notificationId == intId);
      notifyListeners();
    }
  }
}
