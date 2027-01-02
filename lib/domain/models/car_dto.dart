import 'package:carcentric/core/constants/enums.dart';
import 'package:carcentric/core/models/address_model.dart';
import 'package:equatable/equatable.dart';

class CreateCarDto extends Equatable {
  final String title;
  final String brand;
  final String model;
  final int year;
  final CarType carType;
  final double pricePerDay;
  final FuelType fuelType;
  final Drivetrain? drivetrain;
  final int doors;
  final double mileage;
  final double? trunkSpace;
  final List<CarFeature>? features;
  final Address? address;
  final bool? isAvailable;
  final List<String>? images;
  final String? createdAt;

  const CreateCarDto({
    required this.title,
    required this.brand,
    required this.model,
    required this.year,
    required this.pricePerDay,
    required this.carType,
    required this.fuelType,
    this.drivetrain,
    required this.doors,
    required this.mileage,
    this.trunkSpace,
    this.features,
    this.address,
    this.isAvailable,
    this.images,
    this.createdAt,
  });

  static const CreateCarDto initial = CreateCarDto(
    title: '',
    brand: '',
    model: '',
    year: 2026,
    carType: CarType.notSpecified,
    pricePerDay: 0.0,
    fuelType: FuelType.notSpecified,
    doors: 0,
    mileage: 0.0,
  );

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'brand': brand,
      'model': model,
      'year': year,
      'carType': carType.name,
      'pricePerDay': pricePerDay,
      'fuelType': fuelType.apiValue,
      if (drivetrain != null) 'drivetrain': drivetrain!.apiValue,
      'doors': doors,
      'mileage': mileage,
      if (trunkSpace != null) 'trunkSpace': trunkSpace,
      if (features != null)
        'features': features!.map((f) => f.apiValue).toList(),
      if (address != null) 'address': address!.toJson(),
      'isAvailable': isAvailable ?? true,
      if (images != null) 'images': images,
    };
  }

  CreateCarDto copyWith({
    String? title,
    String? brand,
    String? model,
    int? year,
    CarType? carType,
    double? pricePerDay,
    FuelType? fuelType,
    Drivetrain? drivetrain,
    int? doors,
    double? mileage,
    double? trunkSpace,
    List<CarFeature>? features,
    Address? address,
    bool? isAvailable,
    List<String>? images,
    String? createdAt,
  }) {
    return CreateCarDto(
      title: title ?? this.title,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      year: year ?? this.year,
      carType: carType ?? this.carType,
      pricePerDay: pricePerDay ?? this.pricePerDay,
      fuelType: fuelType ?? this.fuelType,
      drivetrain: drivetrain ?? this.drivetrain,
      doors: doors ?? this.doors,
      mileage: mileage ?? this.mileage,
      trunkSpace: trunkSpace ?? this.trunkSpace,
      features: features ?? this.features,
      address: address ?? this.address,
      isAvailable: isAvailable ?? this.isAvailable,
      images: images ?? this.images,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory CreateCarDto.fromJson(Map<String, dynamic> json) {
    return CreateCarDto(
      title: json['title'] as String,
      brand: json['brand'] as String,
      model: json['model'] as String,
      year: (json['year'] as num).toInt(),
      carType: CarType.values.firstWhere(
        (e) => e.name == (json['carType'] ?? json['type']),
        orElse: () => CarType.suv,
      ),
      pricePerDay: (json['pricePerDay'] as num).toDouble(),
      fuelType: FuelType.fromApiValue(json['fuelType'] as String? ?? 'petrol'),
      drivetrain: Drivetrain.fromApiValue(json['drivetrain'] as String?),
      doors: (json['doors'] as num?)?.toInt() ?? 4,
      mileage: (json['mileage'] as num?)?.toDouble() ?? 0.0,
      trunkSpace: (json['trunkSpace'] as num?)?.toDouble(),
      features: (json['features'] as List<dynamic>?)
          ?.map((e) => CarFeature.fromApiValue(e.toString()))
          .whereType<CarFeature>()
          .toList(),
      address: json['address'] != null
          ? Address.fromJson(json['address'] as Map<String, dynamic>)
          : null,
      isAvailable: json['isAvailable'] as bool?,
      images: (json['images'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      createdAt: json['createdAt'] as String?,
    );
  }

  @override
  List<Object?> get props => [
    title,
    brand,
    model,
    year,
    carType,
    pricePerDay,
    fuelType,
    drivetrain,
    doors,
    mileage,
    trunkSpace,
    features,
    address,
    isAvailable,
    images,
    createdAt,
  ];
}
