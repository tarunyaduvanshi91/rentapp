import 'package:myapp/tenants/tenant.dart';

enum RentCalculationMethod { RELATIVE, FIXED }

class Room {
  final String id;
  final String name;
  final double rent;
  final Tenant? tenant;

  // Renting Details
  final String? colorSeparator;
  final String? roomType;
  final String? roomRemarks;
  final RentCalculationMethod? rentCalculationMethod;

  // Electricity & Water Details
  final String? electricityType;
  final String? meterNoName;
  final int? lastMeterReading;
  final double? perUnitCost;
  final String? waterPlan;

  // Facilities & Additional Info
  final String? furnishingType;
  final String? roomSize;
  final String? floor;

  Room({
    required this.id,
    required this.name,
    required this.rent,
    this.tenant,
    this.colorSeparator,
    this.roomType,
    this.roomRemarks,
    this.rentCalculationMethod,
    this.electricityType,
    this.meterNoName,
    this.lastMeterReading,
    this.perUnitCost,
    this.waterPlan,
    this.furnishingType,
    this.roomSize,
    this.floor,
  });

  Room copyWith({
    String? id,
    String? name,
    double? rent,
    Tenant? tenant,
    String? colorSeparator,
    String? roomType,
    String? roomRemarks,
    RentCalculationMethod? rentCalculationMethod,
    String? electricityType,
    String? meterNoName,
    int? lastMeterReading,
    double? perUnitCost,
    String? waterPlan,
    String? furnishingType,
    String? roomSize,
    String? floor,
  }) {
    return Room(
      id: id ?? this.id,
      name: name ?? this.name,
      rent: rent ?? this.rent,
      tenant: tenant ?? this.tenant,
      colorSeparator: colorSeparator ?? this.colorSeparator,
      roomType: roomType ?? this.roomType,
      roomRemarks: roomRemarks ?? this.roomRemarks,
      rentCalculationMethod: rentCalculationMethod ?? this.rentCalculationMethod,
      electricityType: electricityType ?? this.electricityType,
      meterNoName: meterNoName ?? this.meterNoName,
      lastMeterReading: lastMeterReading ?? this.lastMeterReading,
      perUnitCost: perUnitCost ?? this.perUnitCost,
      waterPlan: waterPlan ?? this.waterPlan,
      furnishingType: furnishingType ?? this.furnishingType,
      roomSize: roomSize ?? this.roomSize,
      floor: floor ?? this.floor,
    );
  }
}
