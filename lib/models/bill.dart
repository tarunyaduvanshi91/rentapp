class Bill {
  int? billId;
  String? placeName;
  int? billOldUnit;
  int? billNewUnit;
  String? billTimestamp;
  int? billNoOfMonths;
  int? billStartingMonth;
  int? billEndingMonth;
  int? billYear;
  String? billPicLoc;
  int? billAmount;
  int? billAmountPaid;
  int? billUnitsTransferredToNextBill;
  String? billRemarks;
  int? billExtraInt;
  String? billExtraString;

  Bill({
    this.billId,
    this.placeName,
    this.billOldUnit,
    this.billNewUnit,
    this.billTimestamp,
    this.billNoOfMonths,
    this.billStartingMonth,
    this.billEndingMonth,
    this.billYear,
    this.billPicLoc,
    this.billAmount,
    this.billAmountPaid,
    this.billUnitsTransferredToNextBill,
    this.billRemarks,
    this.billExtraInt,
    this.billExtraString,
  });

  Map<String, dynamic> toMap() {
    return {
      'BILL_ID': billId,
      'PLACE_NAME': placeName,
      'BILL_OLD_UNIT': billOldUnit,
      'BILL_NEW_UNIT': billNewUnit,
      'BILL_TIMESTAMP': billTimestamp,
      'BILL_NO_OF_MONTHS': billNoOfMonths,
      'BILL_STARTING_MONTH': billStartingMonth,
      'BILL_ENDING_MONTH': billEndingMonth,
      'BILL_YEAR': billYear,
      'BILL_PIC_LOC': billPicLoc,
      'BILL_AMOUNT': billAmount,
      'BILL_AMOUNT_PAID': billAmountPaid,
      'BILL_UNITS_TRANSFERRED_TO_NEXT_BILL': billUnitsTransferredToNextBill,
      'BILL_REMARKS': billRemarks,
      'BILL_EXTRA_INT': billExtraInt,
      'BILL_EXTRA_STRING': billExtraString,
    };
  }

  factory Bill.fromMap(Map<String, dynamic> map) {
    return Bill(
      billId: map['BILL_ID'],
      placeName: map['PLACE_NAME'],
      billOldUnit: map['BILL_OLD_UNIT'],
      billNewUnit: map['BILL_NEW_UNIT'],
      billTimestamp: map['BILL_TIMESTAMP'],
      billNoOfMonths: map['BILL_NO_OF_MONTHS'],
      billStartingMonth: map['BILL_STARTING_MONTH'],
      billEndingMonth: map['BILL_ENDING_MONTH'],
      billYear: map['BILL_YEAR'],
      billPicLoc: map['BILL_PIC_LOC'],
      billAmount: map['BILL_AMOUNT'],
      billAmountPaid: map['BILL_AMOUNT_PAID'],
      billUnitsTransferredToNextBill: map['BILL_UNITS_TRANSFERRED_TO_NEXT_BILL'],
      billRemarks: map['BILL_REMARKS'],
      billExtraInt: map['BILL_EXTRA_INT'],
      billExtraString: map['BILL_EXTRA_STRING'],
    );
  }
}
