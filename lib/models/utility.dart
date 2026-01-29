class Utility {
  int? utilityId;
  String? placeName;
  String? utilityTimestamp;
  String? utilityMeterNo;
  int? utilityDateMonth;
  int? utilityDateYear;
  String? utilityRemarks;
  String? utilityExtra;
  int? utilityOldReading;
  int? utilityNewReading;

  Utility({
    this.utilityId,
    this.placeName,
    this.utilityTimestamp,
    this.utilityMeterNo,
    this.utilityDateMonth,
    this.utilityDateYear,
    this.utilityRemarks,
    this.utilityExtra,
    this.utilityOldReading,
    this.utilityNewReading,
  });

  Map<String, dynamic> toMap() {
    return {
      'UTILITY_ID': utilityId,
      'PLACE_NAME': placeName,
      'UTILITY_TIMESTAMP': utilityTimestamp,
      'UTILITY_METER_NO': utilityMeterNo,
      'UTILITY_DATE_MONTH': utilityDateMonth,
      'UTILITY_DATE_YEAR': utilityDateYear,
      'UTILITY_REMARKS': utilityRemarks,
      'UTILITY_EXTRA': utilityExtra,
      'UTILITY_OLD_READING': utilityOldReading,
      'UTILITY_NEW_READING': utilityNewReading,
    };
  }

  factory Utility.fromMap(Map<String, dynamic> map) {
    return Utility(
      utilityId: map['UTILITY_ID'],
      placeName: map['PLACE_NAME'],
      utilityTimestamp: map['UTILITY_TIMESTAMP'],
      utilityMeterNo: map['UTILITY_METER_NO'],
      utilityDateMonth: map['UTILITY_DATE_MONTH'],
      utilityDateYear: map['UTILITY_DATE_YEAR'],
      utilityRemarks: map['UTILITY_REMARKS'],
      utilityExtra: map['UTILITY_EXTRA'],
      utilityOldReading: map['UTILITY_OLD_READING'],
      utilityNewReading: map['UTILITY_NEW_READING'],
    );
  }
}
