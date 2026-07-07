import 'package:carcentric/core/models/user_model.dart';

class AuthResponseModel {
  final UserModel? user;
  final String? token;

  AuthResponseModel({this.user, this.token});

  AuthResponseModel copyWith({UserModel? data, String? token}) =>
      AuthResponseModel(user: user ?? user, token: token ?? this.token);

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      user: UserModel.fromJson(json['user']),
      token: json['token'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'user': user?.toJson(), 'token': token};
  }
}

class UpdateResponseModel {
  final UserModel? user;

  UpdateResponseModel({this.user});

  UpdateResponseModel copyWith({UserModel? data, String? token}) =>
      UpdateResponseModel(user: user ?? user);

  factory UpdateResponseModel.fromJson(Map<String, dynamic> json) {
    return UpdateResponseModel(user: UserModel.fromJson(json['data']));
  }

  Map<String, dynamic> toJson() {
    return {'user': user?.toJson()};
  }
}
