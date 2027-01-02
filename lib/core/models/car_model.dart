import 'package:carcentric/core/constants/enums.dart';
import 'package:carcentric/core/models/address_model.dart';

class CarModel {
  final String id;
  final String title;
  final String brand;
  final String model;
  final int year;
  final double pricePerDay;
  final CarType type;
  final FuelType fuelType;
  final Drivetrain? drivetrain;
  final int doors;
  final double mileage;
  final double? trunkSpace;
  final List<CarFeature> features;
  final Address? address;
  final bool isAvailable;
  final List<String> images;
  final String ownerId;
  final String slug;
  final DateTime createdAt;

  const CarModel({
    required this.id,
    required this.title,
    required this.brand,
    required this.model,
    required this.year,
    required this.pricePerDay,
    required this.type,
    required this.fuelType,
    this.drivetrain,
    required this.doors,
    required this.mileage,
    this.trunkSpace,
    required this.features,
    this.address,
    required this.isAvailable,
    required this.images,
    required this.ownerId,
    required this.slug,
    required this.createdAt,
  });

  factory CarModel.fromJson(Map<String, dynamic> json) {
    return CarModel(
      id: json['id'] as String,
      title: json['title'] as String,
      brand: json['brand'] as String,
      model: json['model'] as String,
      year: (json['year'] as num).toInt(),
      pricePerDay: (json['pricePerDay'] as num).toDouble(),

      // Backend uses "type", while CreateCarDto uses "carType".
      type: CarType.values.firstWhere(
        (e) => e.name == (json['type'] ?? json['carType']),
        orElse: () => CarType.suv,
      ),

      fuelType: FuelType.fromApiValue(json['fuelType'] as String? ?? 'petrol'),

      drivetrain: Drivetrain.fromApiValue(json['drivetrain'] as String?),

      doors: (json['doors'] as num?)?.toInt() ?? 4,

      mileage: (json['mileage'] as num?)?.toDouble() ?? 0.0,

      trunkSpace: (json['trunkSpace'] as num?)?.toDouble(),

      features:
          (json['features'] as List<dynamic>?)
              ?.map((e) => CarFeature.fromApiValue(e.toString()))
              .whereType<CarFeature>()
              .toList() ??
          [],

      address: json['address'] == null
          ? null
          : Address.fromJson(json['address'] as Map<String, dynamic>),

      isAvailable: json['isAvailable'] as bool? ?? true,

      images:
          (json['images'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],

      ownerId: json['ownerId'] as String? ?? '',

      slug: json['slug'] as String? ?? '',

      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'brand': brand,
      'model': model,
      'year': year,
      'pricePerDay': pricePerDay,
      'type': type.name,
      'fuelType': fuelType.apiValue,
      'drivetrain': drivetrain?.apiValue,
      'doors': doors,
      'mileage': mileage,
      'trunkSpace': trunkSpace,
      'features': features.map((e) => e.apiValue).toList(),
      'address': address?.toJson(),
      'isAvailable': isAvailable,
      'images': images,
      'ownerId': ownerId,
      'slug': slug,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
