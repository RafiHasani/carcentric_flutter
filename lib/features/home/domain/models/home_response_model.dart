import 'package:carcentric/core/models/car_model.dart';
import 'package:carcentric/features/home/domain/models/pagination_model.dart';

class HomeResponseModel {
  PaginatedCarResponseModel? data;
  int? statusCode;
  String? message;
  String? error;

  HomeResponseModel({this.data, this.statusCode, this.message, this.error});

  HomeResponseModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null
        ? PaginatedCarResponseModel.fromJson(json['data'])
        : null;
    statusCode = json['statusCode'];
    message = json['message'];
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['statusCode'] = statusCode;
    data['message'] = message;
    data['error'] = error;
    return data;
  }
}

class PaginatedCarResponseModel {
  List<CarModel>? data;
  Meta? meta;

  PaginatedCarResponseModel({this.data, this.meta});

  PaginatedCarResponseModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <CarModel>[];
      json['data'].forEach((v) {
        data!.add(CarModel.fromJson(v));
      });
    }
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (meta != null) {
      data['meta'] = meta!.toJson();
    }
    return data;
  }
}
