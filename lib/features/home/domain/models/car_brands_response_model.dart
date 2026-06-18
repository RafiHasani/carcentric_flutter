import 'package:carcentric/core/models/car_brand_model.dart';

class CarBrandsResponseModel {
  List<CarBrandModel>? data;
  int? statusCode;
  String? message;
  String? error;

  CarBrandsResponseModel({
    this.data,
    this.statusCode,
    this.message,
    this.error,
  });

  CarBrandsResponseModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <CarBrandModel>[];
      json['data'].forEach((v) {
        data!.add(CarBrandModel.fromJson(v));
      });
    }
    statusCode = json['statusCode'];
    message = json['message'];
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['statusCode'] = statusCode;
    data['message'] = message;
    data['error'] = error;
    return data;
  }
}
