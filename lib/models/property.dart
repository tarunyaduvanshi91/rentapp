class Property {
  String? placeName;
  String? placeAddress;
  String? placeOwner;
  String? placeMobileNo;
  String? placeEmailId;
  String? placeWebsite;
  String? placePaymentBankDetails;
  String? placePaymentPaytmDetails;
  String? placePaymentUpiDetails;
  String? placePaymentQrcodeDetails;
  int? perUnitCost;
  String? placeExtra;
  int? placeLogo;
  String? placeImageLogo;
  String? placeMeterData;
  String? placeDocTemplate;
  String? placeDigitalSignature;
  String? rentReminder;
  String? placeTimestamp;
  String? placeTotalNoOfFloors;
  String? placeAge;
  String? placeImagesAndDocuments;
  String? placeAmenities;
  String? placeTermsAndConditions;

  Property({
    this.placeName,
    this.placeAddress,
    this.placeOwner,
    this.placeMobileNo,
    this.placeEmailId,
    this.placeWebsite,
    this.placePaymentBankDetails,
    this.placePaymentPaytmDetails,
    this.placePaymentUpiDetails,
    this.placePaymentQrcodeDetails,
    this.perUnitCost,
    this.placeExtra,
    this.placeLogo,
    this.placeImageLogo,
    this.placeMeterData,
    this.placeDocTemplate,
    this.placeDigitalSignature,
    this.rentReminder,
    this.placeTimestamp,
    this.placeTotalNoOfFloors,
    this.placeAge,
    this.placeImagesAndDocuments,
    this.placeAmenities,
    this.placeTermsAndConditions,
  });

  Map<String, dynamic> toMap() {
    return {
      'PLACE_NAME': placeName,
      'PLACE_ADDRESS': placeAddress,
      'PLACE_OWNER': placeOwner,
      'PLACE_MOBILE_NO': placeMobileNo,
      'PLACE_EMAIL_ID': placeEmailId,
      'PLACE_WEBSITE': placeWebsite,
      'PLACE_PAYMENT_BANK_DETAILS': placePaymentBankDetails,
      'PLACE_PAYMENT_PAYTM_DETAILS': placePaymentPaytmDetails,
      'PLACE_PAYMENT_UPI_DETAILS': placePaymentUpiDetails,
      'PLACE_PAYMENT_QRCODE_DETAILS': placePaymentQrcodeDetails,
      'PER_UNIT_COST': perUnitCost,
      'PLACE_EXTRA': placeExtra,
      'PLACE_LOGO': placeLogo,
      'PLACE_IMAGE_LOGO': placeImageLogo,
      'PLACE_METER_DATA': placeMeterData,
      'PLACE_DOC_TEMPLATE': placeDocTemplate,
      'PLACE_DIGITAL_SIGNATURE': placeDigitalSignature,
      'RENT_REMINDER': rentReminder,
      'PLACE_TIMESTAMP': placeTimestamp,
      'PLACE_TOTAL_NO_OF_FLOORS': placeTotalNoOfFloors,
      'PLACE_AGE': placeAge,
      'PLACE_IMAGES_AND_DOCUMENTS': placeImagesAndDocuments,
      'PLACE_AMENITIES': placeAmenities,
      'PLACE_TERMS_AND_CONDITIONS': placeTermsAndConditions,
    };
  }

  factory Property.fromMap(Map<String, dynamic> map) {
    return Property(
      placeName: map['PLACE_NAME'],
      placeAddress: map['PLACE_ADDRESS'],
      placeOwner: map['PLACE_OWNER'],
      placeMobileNo: map['PLACE_MOBILE_NO'],
      placeEmailId: map['PLACE_EMAIL_ID'],
      placeWebsite: map['PLACE_WEBSITE'],
      placePaymentBankDetails: map['PLACE_PAYMENT_BANK_DETAILS'],
      placePaymentPaytmDetails: map['PLACE_PAYMENT_PAYTM_DETAILS'],
      placePaymentUpiDetails: map['PLACE_PAYMENT_UPI_DETAILS'],
      placePaymentQrcodeDetails: map['PLACE_PAYMENT_QRCODE_DETAILS'],
      perUnitCost: map['PER_UNIT_COST'],
      placeExtra: map['PLACE_EXTRA'],
      placeLogo: map['PLACE_LOGO'],
      placeImageLogo: map['PLACE_IMAGE_LOGO'],
      placeMeterData: map['PLACE_METER_DATA'],
      placeDocTemplate: map['PLACE_DOC_TEMPLATE'],
      placeDigitalSignature: map['PLACE_DIGITAL_SIGNATURE'],
      rentReminder: map['RENT_REMINDER'],
      placeTimestamp: map['PLACE_TIMESTAMP'],
      placeTotalNoOfFloors: map['PLACE_TOTAL_NO_OF_FLOORS'],
      placeAge: map['PLACE_AGE'],
      placeImagesAndDocuments: map['PLACE_IMAGES_AND_DOCUMENTS'],
      placeAmenities: map['PLACE_AMENITIES'],
      placeTermsAndConditions: map['PLACE_TERMS_AND_CONDITIONS'],
    );
  }
}
