import 'package:carcentric/features/auth/domain/models/user.dart';

class Appconfig {
  static final Appconfig _singleton = Appconfig._internal();
  factory Appconfig() {
    return _singleton;
  }

  Appconfig._internal();

  final String baseUrl = 'http://localhost:3000';

  String? token;
  User? user;
  List<String> searchedProducts = [];

  String? appLang;
}
