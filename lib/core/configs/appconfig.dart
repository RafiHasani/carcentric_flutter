import 'package:carcentric/core/constants/contants.dart';
import 'package:carcentric/core/models/user_model.dart';
import 'package:mime/mime.dart';
import 'package:uuid/uuid.dart';

class Appconfig {
  static final Appconfig _singleton = Appconfig._internal();
  factory Appconfig() {
    return _singleton;
  }

  Appconfig._internal();

  final String baseUrl = 'http://localhost:3000/';
  final String minioBaseUrl = 'http://localhost:9000/';

  String? token;
  UserModel? user;
  List<String> searchedProducts = [];

  String? appLang;

  final List<int> carModelYears = List.generate(
    2026 - 1990 + 1,
    (index) => 1990 + index,
  );

  String getImageUrl(String imagePath) {
    return '$minioBaseUrl${Constants.carcentricBucket}/$imagePath';
  }

  String getFileContentType(String path) {
    // Pass the file path into the lookup function
    final String? contentType = lookupMimeType(path);

    // Return the content type, or a fallback default if it cannot be determined
    return contentType ?? 'application/octet-stream';
  }

  String getImageKey({required String prefixPath}) {
    final key = Uuid().v4();
    return '$prefixPath$key';
  }

  List<String> provinceList = [
    "Badakhshan",
    "Badghis",
    "Baghlan",
    "Balkh",
    "Bamyan",
    "Daykundi",
    "Farah",
    "Faryab",
    "Ghazni",
    "Ghor",
    "Helmand",
    "Herat",
    "Jowzjan",
    "Kabul",
    "Kandahar",
    "Kapisa",
    "Khost",
    "Kunar",
    "Kunduz",
    "Laghman",
    "Logar",
    "Nangarhar",
    "Nimruz",
    "Nuristan",
    "Paktia",
    "Paktika",
    "Panjshir",
    "Parwan",
    "Samangan",
    "Sar-e Pol",
    "Takhar",
    "Uruzgan",
    "Wardak",
    "Zabul",
  ];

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
