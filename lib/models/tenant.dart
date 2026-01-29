class Tenant {
  int? tenantId;
  String? roomNo;
  String? placeName;
  String? tenantTimestamp;
  int? balance;
  String? name;
  String? address;
  int? advance;
  String? mobileNo;
  String? tenantExtra;
  int? noOfPeople;
  String? profilePicLoc;
  String? idProffPicLoc;
  String? tenantExtraService;
  String? remarksRoom;
  String? moveInDate;
  String? moveOutDate;
  String? depositPaidDate;
  String? startRentFromDate;
  String? leaseStartDate;
  String? leaseEndDate;
  String? leaseDetails;
  String? workAddress;
  String? emergencyContactPerson;
  String? emergencyContactNo;
  String? tenantEmailId;
  String? tenantIdVerified;

  Tenant({
    this.tenantId,
    this.roomNo,
    this.placeName,
    this.tenantTimestamp,
    this.balance,
    this.name,
    this.address,
    this.advance,
    this.mobileNo,
    this.tenantExtra,
    this.noOfPeople,
    this.profilePicLoc,
    this.idProffPicLoc,
    this.tenantExtraService,
    this.remarksRoom,
    this.moveInDate,
    this.moveOutDate,
    this.depositPaidDate,
    this.startRentFromDate,
    this.leaseStartDate,
    this.leaseEndDate,
    this.leaseDetails,
    this.workAddress,
    this.emergencyContactPerson,
    this.emergencyContactNo,
    this.tenantEmailId,
    this.tenantIdVerified,
  });

  Map<String, dynamic> toMap() {
    return {
      'TENANT_ID': tenantId,
      'ROOM_NO': roomNo,
      'PLACE_NAME': placeName,
      'TENANT_TIMESTAMP': tenantTimestamp,
      'BALANCE': balance,
      'NAME': name,
      'ADDRESS': address,
      'ADVANCE': advance,
      'MOBILE_NO': mobileNo,
      'TENANT_EXTRA': tenantExtra,
      'NO_OF_PEOPLE': noOfPeople,
      'PROFILE_PIC_LOC': profilePicLoc,
      'ID_PROFF_PIC_LOC': idProffPicLoc,
      'TENANT_EXTRA_SERVICE': tenantExtraService,
      'REMARKS_ROOM': remarksRoom,
      'MOVE_IN_DATE': moveInDate,
      'MOVE_OUT_DATE': moveOutDate,
      'DEPOSIT_PAID_DATE': depositPaidDate,
      'START_RENT_FROM_DATE': startRentFromDate,
      'LEASE_START_DATE': leaseStartDate,
      'LEASE_END_DATE': leaseEndDate,
      'LEASE_DETAILS': leaseDetails,
      'WORK_ADDRESS': workAddress,
      'EMERGENCY_CONTACT_PERSON': emergencyContactPerson,
      'EMERGENCY_CONTACT_NO': emergencyContactNo,
      'TENANT_EMAIL_ID': tenantEmailId,
      'TENANT_ID_VERIFIED': tenantIdVerified,
    };
  }

  factory Tenant.fromMap(Map<String, dynamic> map) {
    return Tenant(
      tenantId: map['TENANT_ID'],
      roomNo: map['ROOM_NO'],
      placeName: map['PLACE_NAME'],
      tenantTimestamp: map['TENANT_TIMESTAMP'],
      balance: map['BALANCE'],
      name: map['NAME'],
      address: map['ADDRESS'],
      advance: map['ADVANCE'],
      mobileNo: map['MOBILE_NO'],
      tenantExtra: map['TENANT_EXTRA'],
      noOfPeople: map['NO_OF_PEOPLE'],
      profilePicLoc: map['PROFILE_PIC_LOC'],
      idProffPicLoc: map['ID_PROFF_PIC_LOC'],
      tenantExtraService: map['TENANT_EXTRA_SERVICE'],
      remarksRoom: map['REMARKS_ROOM'],
      moveInDate: map['MOVE_IN_DATE'],
      moveOutDate: map['MOVE_OUT_DATE'],
      depositPaidDate: map['DEPOSIT_PAID_DATE'],
      startRentFromDate: map['START_RENT_FROM_DATE'],
      leaseStartDate: map['LEASE_START_DATE'],
      leaseEndDate: map['LEASE_END_DATE'],
      leaseDetails: map['LEASE_DETAILS'],
      workAddress: map['WORK_ADDRESS'],
      emergencyContactPerson: map['EMERGENCY_CONTACT_PERSON'],
      emergencyContactNo: map['EMERGENCY_CONTACT_NO'],
      tenantEmailId: map['TENANT_EMAIL_ID'],
      tenantIdVerified: map['TENANT_ID_VERIFIED'],
    );
  }
}
