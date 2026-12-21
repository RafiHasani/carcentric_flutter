import 'package:carcentric/core/models/address_model.dart';

class CarModel {
  final String id;
  final String title;
  final String brand;
  final String model;
  final int year;
  final double pricePerDay;
  final String type;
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
      type: json['type'] as String,
      address: json['address'] == null
          ? null
          : Address.fromJson(json['address'] as Map<String, dynamic>),
      isAvailable: json['isAvailable'] as bool,
      images: List<String>.from(json['images'] ?? []),
      ownerId: json['ownerId'] as String,
      slug: json['slug'] as String,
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
      'type': type,
      'address': address?.toJson(),
      'isAvailable': isAvailable,
      'images': images,
      'ownerId': ownerId,
      'slug': slug,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
