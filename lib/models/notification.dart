class Notification {
  int? notificationId;
  String? notificationPlaceId;
  String? notificationEnabled;
  int? notificationSound;
  int? notificationVibration;
  int? notificationHighPriority;
  int? notificationMerge;
  String? notificationFrequency;
  String? notificationTime;
  String? notificationSnooze;
  int? notificationRentDueReminder;
  int? notificationRentOverdueReminder;
  String? notificationRentPaidStatusMode;

  Notification({
    this.notificationId,
    this.notificationPlaceId,
    this.notificationEnabled,
    this.notificationSound,
    this.notificationVibration,
    this.notificationHighPriority,
    this.notificationMerge,
    this.notificationFrequency,
    this.notificationTime,
    this.notificationSnooze,
    this.notificationRentDueReminder,
    this.notificationRentOverdueReminder,
    this.notificationRentPaidStatusMode,
  });

  Map<String, dynamic> toMap() {
    return {
      'NOTIFICATION_ID': notificationId,
      'NOTIFICATION_PLACE_ID': notificationPlaceId,
      'NOTIFICATION_ENABLED': notificationEnabled,
      'NOTIFICATION_SOUND': notificationSound,
      'NOTIFICATION_VIBRATION': notificationVibration,
      'NOTIFICATION_HIGH_PRIORITY': notificationHighPriority,
      'NOTIFICATION_MERGE': notificationMerge,
      'NOTIFICATION_FREQUENCY': notificationFrequency,
      'NOTIFICATION_TIME': notificationTime,
      'NOTIFICATION_SNOOZE': notificationSnooze,
      'NOTIFICATION_RENT_DUE_REMINDER': notificationRentDueReminder,
      'NOTIFICATION_RENT_OVERDUE_REMINDER': notificationRentOverdueReminder,
      'NOTIFICATION_RENT_PAID_STATUS_MODE': notificationRentPaidStatusMode,
    };
  }

  factory Notification.fromMap(Map<String, dynamic> map) {
    return Notification(
      notificationId: map['NOTIFICATION_ID'],
      notificationPlaceId: map['NOTIFICATION_PLACE_ID'],
      notificationEnabled: map['NOTIFICATION_ENABLED'],
      notificationSound: map['NOTIFICATION_SOUND'],
      notificationVibration: map['NOTIFICATION_VIBRATION'],
      notificationHighPriority: map['NOTIFICATION_HIGH_PRIORITY'],
      notificationMerge: map['NOTIFICATION_MERGE'],
      notificationFrequency: map['NOTIFICATION_FREQUENCY'],
      notificationTime: map['NOTIFICATION_TIME'],
      notificationSnooze: map['NOTIFICATION_SNOOZE'],
      notificationRentDueReminder: map['NOTIFICATION_RENT_DUE_REMINDER'],
      notificationRentOverdueReminder: map['NOTIFICATION_RENT_OVERDUE_REMINDER'],
      notificationRentPaidStatusMode: map['NOTIFICATION_RENT_PAID_STATUS_MODE'],
    );
  }
}
