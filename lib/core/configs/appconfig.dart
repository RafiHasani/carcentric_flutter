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

  String getGreetingMsg() {
    final hour = DateTime.now().hour;

    String greeting = "";

    if (hour >= 5 && hour < 12) {
      greeting = "Good morning";
    } else if (hour >= 12 && hour < 17) {
      greeting = "Good afternoon";
    } else {
      greeting = "Good evening";
    }

    return greeting;
  }
}
