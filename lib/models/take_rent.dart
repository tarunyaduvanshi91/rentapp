class TakeRent {
  int? id;
  String? roomNo;
  String? takeRentNoOfMonths;
  int? roomRent;
  int? oldReading;
  int? newReading;
  int? perUnitCostOfSingleRoom;
  int? totalElectricityAmt;
  String? waterPlan;
  int? oldBalance;
  String? amountAddedRemoved;
  int? totalAmount;
  int? amountPaid;
  int? balance;
  String? takeRentTimestamp;
  String? placeName;
  int? month;
  int? year;
  int? tenantId;
  String? takeRentExtra;
  String? updatable;

  TakeRent({
    this.id,
    this.roomNo,
    this.takeRentNoOfMonths,
    this.roomRent,
    this.oldReading,
    this.newReading,
    this.perUnitCostOfSingleRoom,
    this.totalElectricityAmt,
    this.waterPlan,
    this.oldBalance,
    this.amountAddedRemoved,
    this.totalAmount,
    this.amountPaid,
    this.balance,
    this.takeRentTimestamp,
    this.placeName,
    this.month,
    this.year,
    this.tenantId,
    this.takeRentExtra,
    this.updatable,
  });

  Map<String, dynamic> toMap() {
    return {
      'ID': id,
      'ROOM_NO': roomNo,
      'TAKE_RENT_NO_OF_MONTHS': takeRentNoOfMonths,
      'ROOM_RENT': roomRent,
      'OLD_READING': oldReading,
      'NEW_READING': newReading,
      'PER_UNIT_COST_OF_SINGLE_ROOM': perUnitCostOfSingleRoom,
      'TOTAL_ELECTRICITY_AMT': totalElectricityAmt,
      'WATER_PLAN': waterPlan,
      'OLD_BALANCE': oldBalance,
      'AMOUNT_ADDED_REMOVED': amountAddedRemoved,
      'TOTAL_AMOUNT': totalAmount,
      'AMOUNT_PAID': amountPaid,
      'BALANCE': balance,
      'TAKE_RENT_TIMESTAMP': takeRentTimestamp,
      'PLACE_NAME': placeName,
      'MONTH': month,
      'YEAR': year,
      'TENANT_ID': tenantId,
      'TAKE_RENT_EXTRA': takeRentExtra,
      'UPDATABLE': updatable,
    };
  }

  factory TakeRent.fromMap(Map<String, dynamic> map) {
    return TakeRent(
      id: map['ID'],
      roomNo: map['ROOM_NO'],
      takeRentNoOfMonths: map['TAKE_RENT_NO_OF_MONTHS'],
      roomRent: map['ROOM_RENT'],
      oldReading: map['OLD_READING'],
      newReading: map['NEW_READING'],
      perUnitCostOfSingleRoom: map['PER_UNIT_COST_OF_SINGLE_ROOM'],
      totalElectricityAmt: map['TOTAL_ELECTRICITY_AMT'],
      waterPlan: map['WATER_PLAN'],
      oldBalance: map['OLD_BALANCE'],
      amountAddedRemoved: map['AMOUNT_ADDED_REMOVED'],
      totalAmount: map['TOTAL_AMOUNT'],
      amountPaid: map['AMOUNT_PAID'],
      balance: map['BALANCE'],
      takeRentTimestamp: map['TAKE_RENT_TIMESTAMP'],
      placeName: map['PLACE_NAME'],
      month: map['MONTH'],
      year: map['YEAR'],
      tenantId: map['TENANT_ID'],
      takeRentExtra: map['TAKE_RENT_EXTRA'],
      updatable: map['UPDATABLE'],
    );
  }
}
