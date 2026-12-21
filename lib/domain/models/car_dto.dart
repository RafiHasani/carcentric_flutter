import 'package:carcentric/core/constants/enums.dart';
import 'package:carcentric/core/models/address_model.dart';

class CreateCarDto {
  final String title;
  final String brand;
  final String model;
  final int year;
  final CarType carType;
  final double pricePerDay;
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
    this.address,
    this.isAvailable,
    this.images,
    this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'brand': brand,
      'model': model,
      'year': year,
      'carType': carType.name,
      'pricePerDay': pricePerDay,
      'address': address?.toJson(),
      'isAvailable': isAvailable,
      'images': images,
    };
  }

  CreateCarDto copyWith({
    String? title,
    String? brand,
    String? model,
    int? year,
    CarType? carType,
    double? pricePerDay,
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
      address: address ?? this.address,
      isAvailable: isAvailable ?? this.isAvailable,
      images: images ?? this.images,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory CreateCarDto.fromJson(Map<String, dynamic> json) {
    return CreateCarDto(
      title: json['title'],
      brand: json['brand'],
      model: json['model'],
      year: json['year'],
      carType: json['carType'],
      pricePerDay: json['pricePerDay'],
      address: Address.fromJson(json['address']),
      isAvailable: json['isAvailable'],
      images: List<String>.from(json['images']),
      createdAt: json['createdAt'],
    );
  }
}
