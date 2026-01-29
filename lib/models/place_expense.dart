class PlaceExpense {
  int? expenseId;
  String? placeName;
  String? expenseTimestamp;
  String? expenseType;
  String? expenseRemarks;
  String? expensePicLoc;
  String? expenseDurationOfPayment;
  int? expenseAmtSpend;
  String? expenseMonth;
  String? expenseYear;
  String? expenseDistributeRooms;
  String? expenseExtra;

  PlaceExpense({
    this.expenseId,
    this.placeName,
    this.expenseTimestamp,
    this.expenseType,
    this.expenseRemarks,
    this.expensePicLoc,
    this.expenseDurationOfPayment,
    this.expenseAmtSpend,
    this.expenseMonth,
    this.expenseYear,
    this.expenseDistributeRooms,
    this.expenseExtra,
  });

  Map<String, dynamic> toMap() {
    return {
      'EXPENSE_ID': expenseId,
      'PLACE_NAME': placeName,
      'EXPENSE_TIMESTAMP': expenseTimestamp,
      'EXPENSE_TYPE': expenseType,
      'EXPENSE_REMARKS': expenseRemarks,
      'EXPENSE_PIC_LOC': expensePicLoc,
      'EXPENSE_DURATION_OF_PAYMENT': expenseDurationOfPayment,
      'EXPENSE_AMT_SPEND': expenseAmtSpend,
      'EXPENSE_MONTH': expenseMonth,
      'EXPENSE_YEAR': expenseYear,
      'EXPENSE_DISTRIBUTE_ROOMS': expenseDistributeRooms,
      'EXPENSE_EXTRA': expenseExtra,
    };
  }

  factory PlaceExpense.fromMap(Map<String, dynamic> map) {
    return PlaceExpense(
      expenseId: map['EXPENSE_ID'],
      placeName: map['PLACE_NAME'],
      expenseTimestamp: map['EXPENSE_TIMESTAMP'],
      expenseType: map['EXPENSE_TYPE'],
      expenseRemarks: map['EXPENSE_REMARKS'],
      expensePicLoc: map['EXPENSE_PIC_LOC'],
      expenseDurationOfPayment: map['EXPENSE_DURATION_OF_PAYMENT'],
      expenseAmtSpend: map['EXPENSE_AMT_SPEND'],
      expenseMonth: map['EXPENSE_MONTH'],
      expenseYear: map['EXPENSE_YEAR'],
      expenseDistributeRooms: map['EXPENSE_DISTRIBUTE_ROOMS'],
      expenseExtra: map['EXPENSE_EXTRA'],
    );
  }
}
