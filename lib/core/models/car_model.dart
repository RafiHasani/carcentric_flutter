import 'package:carcentric/core/models/address_model.dart';
import 'package:carcentric/core/models/user_model.dart';

class CarModel {
  String? id;
  String? title;
  String? brand;
  String? model;
  int? year;
  int? pricePerDay;
  String? type;
  Address? address;
  bool? isAvailable;
  List<String>? images;
  String? ownerId;
  UserModel? owner;
  String? createdAt;
  String? slug;

  CarModel({
    this.id,
    this.title,
    this.brand,
    this.model,
    this.year,
    this.pricePerDay,
    this.type,
    this.address,
    this.isAvailable,
    this.images,
    this.ownerId,
    this.owner,
    this.createdAt,
    this.slug,
  });

  CarModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    brand = json['brand'];
    model = json['model'];
    year = json['year'];
    pricePerDay = json['price'];
    type = json['type'];
    address = json['address'] != null
        ? Address.fromJson(json['address'])
        : null;
    isAvailable = json['isAvailable'];
    images = json['images']?.cast<String>().toList() ?? [];
    ownerId = json['ownerId'];
    owner = json['owner'] != null ? UserModel.fromJson(json['owner']) : null;
    createdAt = json['createdAt'];
    slug = json['slug'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['brand'] = brand;
    data['model'] = model;
    data['year'] = year;
    data['pricePerDay'] = pricePerDay;
    data['type'] = type;
    if (address != null) {
      data['address'] = address!.toJson();
    }
    data['isAvailable'] = isAvailable;
    data['images'] = images;
    data['ownerId'] = ownerId;
    if (owner != null) {
      data['owner'] = owner!.toJson();
    }
    data['createdAt'] = createdAt;
    data['slug'] = slug;
    return data;
  }
}
