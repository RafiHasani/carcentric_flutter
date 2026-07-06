import 'package:carcentric/core/models/address_model.dart';

class UserModel {
  String? id;
  String? name;
  String? username;
  String? password;
  String? role;
  String? avatar;
  Address? address;
  String? phone;
  String? createdAt;
  String? updatedAt;

  UserModel({
    this.id,
    this.name,
    this.username,
    this.password,
    this.role,
    this.avatar,
    this.address,
    this.phone,
    this.createdAt,
    this.updatedAt,
  });

  UserModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    username = json['username'];
    password = json['password'];
    role = json['role'];
    avatar = json['avatar'];
    address = json['address'] != null
        ? Address.fromJson(json['address'])
        : null;
    phone = json['phone'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['username'] = username;
    data['password'] = password;
    data['role'] = role;
    data['avatar'] = avatar;
    if (address != null) {
      data['address'] = address!.toJson();
    }
    data['phone'] = phone;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}
