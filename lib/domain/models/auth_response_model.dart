import 'package:carcentric/core/models/user_model.dart';

class AuthResponseModel {
  final UserModel? user;

  AuthResponseModel({this.user});

  AuthResponseModel copyWith({UserModel? data, String? token}) =>
      AuthResponseModel(user: user ?? user);

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(user: UserModel.fromJson(json['data']));
  }

  Map<String, dynamic> toJson() {
    return {'user': user?.toJson()};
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
