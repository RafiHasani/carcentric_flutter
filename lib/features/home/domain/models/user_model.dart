import 'package:carcentric/core/models/address_model.dart';

class Owner {
  String? id;
  String? name;
  String? UserModelname;
  String? password;
  String? role;
  String? avatar;
  Address? address;
  String? phone;
  String? createdAt;
  String? updatedAt;

  Owner({
    this.id,
    this.name,
    this.UserModelname,
    this.password,
    this.role,
    this.avatar,
    this.address,
    this.phone,
    this.createdAt,
    this.updatedAt,
  });

  Owner.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    UserModelname = json['UserModelname'];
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
    data['UserModelname'] = UserModelname;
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
