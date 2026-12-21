import 'package:carcentric/core/models/address_model.dart';

class CreateCarDto {
  final String title;
  final String brand;
  final String model;
  final int year;
  final double pricePerDay;
  final Address? address;
  final bool? isAvailable;
  final List<String>? images;

  const CreateCarDto({
    required this.title,
    required this.brand,
    required this.model,
    required this.year,
    required this.pricePerDay,
    this.address,
    this.isAvailable,
    this.images,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'brand': brand,
      'model': model,
      'year': year,
      'pricePerDay': pricePerDay,
      if (address != null) 'address': address!.toJson(),
      if (isAvailable != null) 'isAvailable': isAvailable,
      if (images != null) 'images': images,
    };
  }

  CreateCarDto copyWith({
    String? title,
    String? brand,
    String? model,
    int? year,
    double? pricePerDay,
    Address? address,
    bool? isAvailable,
    List<String>? images,
  }) {
    return CreateCarDto(
      title: title ?? this.title,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      year: year ?? this.year,
      pricePerDay: pricePerDay ?? this.pricePerDay,
      address: address ?? this.address,
      isAvailable: isAvailable ?? this.isAvailable,
      images: images ?? this.images,
    );
  }
}
