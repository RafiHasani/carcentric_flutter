class UserModel {
  String? id;
  String? name;
  String? username;
  String? role;
  String? avatar;
  List<String>? address;
  String? phone;
  String? createdAt;
  String? updatedAt;
  String? accessToken;

  UserModel({
    this.id,
    this.name,
    this.username,
    this.role,
    this.avatar,
    this.address,
    this.phone,
    this.createdAt,
    this.updatedAt,
    this.accessToken,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'username': username,
      'role': role,
      'avatar': avatar,
      'address': address,
      'phone': phone,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'accessToken': accessToken,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    List<String> addres = [];
    if (json['address'] != null) {
      addres = List<String>.from(json['address']);
    }

    return UserModel(
      id: json['id'],
      name: json['name'],
      username: json['username'],
      role: json['role'],
      avatar: json['avatar'],
      address: addres,
      phone: json['phone'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      accessToken: json['access_token'],
    );
  }

  UserModel copyWith({
    String? id,
    String? name,
    String? username,
    String? role,
    String? avatar,
    List<String>? address,
    String? phone,
    String? createdAt,
    String? updatedAt,
    String? accessToken,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      username: username ?? this.username,
      role: role ?? this.role,
      avatar: avatar ?? this.avatar,
      address: address ?? this.address ?? [],
      phone: phone ?? this.phone,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      accessToken: accessToken ?? this.accessToken,
    );
  }
}
