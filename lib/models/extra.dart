class Extra {
  int? extraTableId;
  String? extraTableString;
  String? extraTableStringTwo;
  int? extraTableInt;
  String? extraTableTimestamp;

  Extra({
    this.extraTableId,
    this.extraTableString,
    this.extraTableStringTwo,
    this.extraTableInt,
    this.extraTableTimestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'EXTRA_TABLE_ID': extraTableId,
      'EXTRA_TABLE_STRING': extraTableString,
      'EXTRA_TABLE_STRING_TWO': extraTableStringTwo,
      'EXTRA_TABLE_INT': extraTableInt,
      'EXTRA_TABLE_TIMESTAMP': extraTableTimestamp,
    };
  }

  factory Extra.fromMap(Map<String, dynamic> map) {
    return Extra(
      extraTableId: map['EXTRA_TABLE_ID'],
      extraTableString: map['EXTRA_TABLE_STRING'],
      extraTableStringTwo: map['EXTRA_TABLE_STRING_TWO'],
      extraTableInt: map['EXTRA_TABLE_INT'],
      extraTableTimestamp: map['EXTRA_TABLE_TIMESTAMP'],
    );
  }
}
