import 'package:carcentric/core/models/user_model.dart';

class Appconfig {
  static final Appconfig _singleton = Appconfig._internal();
  factory Appconfig() {
    return _singleton;
  }

  Appconfig._internal();

  final String baseUrl = 'http://localhost:3000';

  String? token;
  UserModel? user;
  List<String> searchedProducts = [];

  String? appLang;
}
