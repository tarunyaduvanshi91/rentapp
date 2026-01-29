class Room {
  int? roomId;
  String? roomNo;
  String? roomType;
  int? roomRent;
  String? roomTimestamp;
  String? placeName;
  String? colorPalette;
  int? reading;
  String? waterPlan;
  String? electricityType;
  String? electricityPaymentMode;
  String? electricityMeterNum;
  int? perUnitCostOfSingleRoom;
  String? roomExtra;
  String? tenantList;
  String? roomTenantMode;
  String? rentCalculationMode;
  String? roomFacilities;
  String? roomFloor;
  String? roomSize;
  String? roomPhotos;
  String? roomFurnishingType;

  Room({
    this.roomId,
    this.roomNo,
    this.roomType,
    this.roomRent,
    this.roomTimestamp,
    this.placeName,
    this.colorPalette,
    this.reading,
    this.waterPlan,
    this.electricityType,
    this.electricityPaymentMode,
    this.electricityMeterNum,
    this.perUnitCostOfSingleRoom,
    this.roomExtra,
    this.tenantList,
    this.roomTenantMode,
    this.rentCalculationMode,
    this.roomFacilities,
    this.roomFloor,
    this.roomSize,
    this.roomPhotos,
    this.roomFurnishingType,
  });

  Map<String, dynamic> toMap() {
    return {
      'ROOM_ID': roomId,
      'ROOM_NO': roomNo,
      'ROOM_TYPE': roomType,
      'ROOM_RENT': roomRent,
      'ROOM_TIMESTAMP': roomTimestamp,
      'PLACE_NAME': placeName,
      'COLOR_PALETTE': colorPalette,
      'READING': reading,
      'WATER_PLAN': waterPlan,
      'ELECTRICITY_TYPE': electricityType,
      'ELECTRICITY_PAYMENT_MODE': electricityPaymentMode,
      'ELECTRICITY_METER_NUM': electricityMeterNum,
      'PER_UNIT_COST_OF_SINGLE_ROOM': perUnitCostOfSingleRoom,
      'ROOM_EXTRA': roomExtra,
      'TENANT_LIST': tenantList,
      'ROOM_TENANT_MODE': roomTenantMode,
      'RENT_CALCULATION_MODE': rentCalculationMode,
      'ROOM_FACILITIES': roomFacilities,
      'ROOM_FLOOR': roomFloor,
      'ROOM_SIZE': roomSize,
      'ROOM_PHOTOS': roomPhotos,
      'ROOM_FURNISHING_TYPE': roomFurnishingType,
    };
  }

  factory Room.fromMap(Map<String, dynamic> map) {
    return Room(
      roomId: map['ROOM_ID'],
      roomNo: map['ROOM_NO'],
      roomType: map['ROOM_TYPE'],
      roomRent: map['ROOM_RENT'],
      roomTimestamp: map['ROOM_TIMESTAMP'],
      placeName: map['PLACE_NAME'],
      colorPalette: map['COLOR_PALETTE'],
      reading: map['READING'],
      waterPlan: map['WATER_PLAN'],
      electricityType: map['ELECTRICITY_TYPE'],
      electricityPaymentMode: map['ELECTRICITY_PAYMENT_MODE'],
      electricityMeterNum: map['ELECTRICITY_METER_NUM'],
      perUnitCostOfSingleRoom: map['PER_UNIT_COST_OF_SINGLE_ROOM'],
      roomExtra: map['ROOM_EXTRA'],
      tenantList: map['TENANT_LIST'],
      roomTenantMode: map['ROOM_TENANT_MODE'],
      rentCalculationMode: map['RENT_CALCULATION_MODE'],
      roomFacilities: map['ROOM_FACILITIES'],
      roomFloor: map['ROOM_FLOOR'],
      roomSize: map['ROOM_SIZE'],
      roomPhotos: map['ROOM_PHOTOS'],
      roomFurnishingType: map['ROOM_FURNISHING_TYPE'],
    );
  }
}
