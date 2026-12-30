import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class Constants {
  static const appLanguage = 'appLang';
  static const authToken = 'authToken';
  static const user = 'user';

  static const usersProfileBucketPath = 'users';
  static const carsBucketPath = 'cars';
  static const carcentricBucket = 'carcentric';

  static const carsBrandsBucketPath = '${Constants.carsBucketPath}/brands';
  static const usersDocumentBucketPath =
      '${Constants.usersProfileBucketPath}/documents';

  static const children = 'children';
  static const parent = 'parent';
  static const products = 'products';
  static const searchHistory = 'searchHistory';

  static const passwordLengthLimit = 25;
  static const usernameLengthLimit = 10;

  static final getGoogleMapAPIKey = dotenv.get('GOOGLEMAPAPIKEY');

  Set<LatLng> getAfghanistanBorderCoordinates() {
    return {
      const LatLng(29.516109126030983, 64.06403572974949),
      const LatLng(29.516109126030983, 62.496233400314466),
      const LatLng(29.90192864934931, 60.993756167939246),
      const LatLng(30.893581230505887, 61.84298242971654),
      const LatLng(31.151095366408217, 61.869112468540465),
      const LatLng(31.25167202821746, 61.80378737148067),
      const LatLng(31.407911808474495, 61.712332235596975),
      const LatLng(31.51935268754171, 61.2942516144143),
      const LatLng(31.575023355045023, 60.876170993231625),
      const LatLng(31.819579140486344, 60.86310597381965),
      const LatLng(32.24047058899873, 60.828431070879455),
      const LatLng(33.14207883083208, 60.61487060499244),
      const LatLng(33.53501778666426, 60.96762612911533),
      const LatLng(33.56768258751574, 60.96762612911533),
      const LatLng(33.63297512448706, 60.654065663228316),
      const LatLng(34.27780910330319, 60.71956843598521),
      const LatLng(34.322731808920054, 60.9370866325781),
      const LatLng(34.5021821430702, 60.84386454832399),
      const LatLng(35.17803025198886, 61.16237333619217),
      const LatLng(35.57707620751554, 61.30220646257332),
      const LatLng(35.406298188996935, 61.954761052352005),
      const LatLng(35.1589788828485, 62.25773282617782),
      const LatLng(35.41262977153977, 63.112268598507065),
      const LatLng(35.6907264069527, 63.2831757529729),
      const LatLng(35.82941258610069, 63.15887964063412),
      const LatLng(35.94270315142303, 63.58614752679873),
      const LatLng(35.993002469328104, 64.08333197615391),
      const LatLng(36.01185645075591, 64.11440600423862),
      const LatLng(36.137434397398955, 64.19985958147154),
      const LatLng(36.137434397398955, 64.29308166572565),
      const LatLng(36.33794162436462, 64.61159045359382),
      const LatLng(36.48798426161051, 64.65043299178299),
      const LatLng(36.63150293914098, 64.63489597774064),
      const LatLng(37.103839087003664, 64.81357163922767),
      const LatLng(37.22765213764586, 65.18645997624405),
      const LatLng(37.27093876988882, 65.6059593553875),
      const LatLng(37.34508655312762, 65.6681074115569),
      const LatLng(37.36978622869439, 65.66033890453572),
      const LatLng(37.51165154576837, 65.74579248176866),
      const LatLng(37.295662821799574, 66.35173602942028),
      const LatLng(37.33273366745972, 66.82561495771195),
      const LatLng(37.16577096633663, 67.2451143368554),
      const LatLng(37.22765213764586, 67.50147506855417),
      const LatLng(36.917739510842814, 68.02973354599406),
      const LatLng(36.99223401867886, 68.29386278471401),
      const LatLng(37.27712054626368, 68.97749142377508),
      const LatLng(37.072854143391844, 69.21054663441032),
      const LatLng(37.221466311067125, 69.48244438940134),
      const LatLng(37.2523904170465, 69.49021290114383),
      const LatLng(37.43149986375566, 69.42029633795326),
      const LatLng(37.523974968586806, 70.18937854008337),
      const LatLng(37.76387419477502, 70.36805420157039),
      const LatLng(37.917247910041155, 70.22045257491281),
      const LatLng(38.43024345763924, 70.88077567171268),
      const LatLng(38.19862135954332, 71.3080435578773),
      const LatLng(37.95401012787266, 71.20705296660202),
      const LatLng(37.917247910041155, 71.51779324744902),
      const LatLng(37.437668440389146, 71.45564519127963),
      const LatLng(36.67512962606993, 71.61101533170311),
      const LatLng(36.99223404509535, 72.69083780764643),
      const LatLng(37.42533080524774, 73.35892944384211),
      const LatLng(37.270938802097, 73.4909940632021),
      const LatLng(37.22765216987256, 74.27561327234075),
      const LatLng(37.06665566467752, 74.3843723706372),
      const LatLng(36.93016035428208, 74.11247462489608),
      const LatLng(36.95499590546715, 73.82503986511261),
      const LatLng(36.89910453293498, 72.94719857171985),
      const LatLng(36.905316708800804, 72.92389305065633),
      const LatLng(36.886678664031535, 72.63645829087287),
      const LatLng(36.50047476005233, 71.75084849045892),
      const LatLng(36.50047476005233, 71.61101536407779),
      const LatLng(36.06839138172778, 71.16044195684964),
      const LatLng(35.336617981390596, 71.49448775384617),
      const LatLng(34.57897149919283, 70.97399778342745),
      const LatLng(34.534186328541914, 70.97399778342745),
      const LatLng(34.36121787668191, 71.0827568817239),
      const LatLng(34.046398982277495, 70.88077569917336),
      const LatLng(34.033524276826995, 70.45350781300874),
      const LatLng(34.097878255723494, 69.88640680046296),
      const LatLng(33.9387233299462, 69.83486015403503),
      const LatLng(33.3891382527048, 70.277665054242),
      const LatLng(33.16182052935467, 69.86593418211973),
      const LatLng(33.07723763866542, 69.48527733808216),
      const LatLng(32.51564378606993, 69.19007407127751),
      const LatLng(31.983471188348865, 69.23668511340456),
      const LatLng(31.66003065263965, 68.81718573426113),
      const LatLng(31.778977172042268, 68.72396365000702),
      const LatLng(31.877982575211266, 68.56859350958352),
      const LatLng(31.891175269426252, 68.19570517256714),
      const LatLng(31.567411267631808, 67.5586875968308),
      const LatLng(31.348730064947716, 66.84398493190115),
      const LatLng(31.009766544983105, 66.33903197552476),
      const LatLng(30.609437767644142, 66.21473585133454),
      const LatLng(30.07980598517992, 66.16035630180092),
      const LatLng(29.951999743603007, 66.1603562609472),
      const LatLng(29.641893776335987, 64.86301558841099),
    };
  }

  bool isPointInsidePolygon(LatLng point, List<LatLng> polygon) {
    int intersectCount = 0;
    for (int j = 0; j < polygon.length - 1; j++) {
      LatLng p1 = polygon[j];
      LatLng p2 = polygon[j + 1];

      if (((p1.latitude > point.latitude) != (p2.latitude > point.latitude)) &&
          (point.longitude <
              (p2.longitude - p1.longitude) *
                      (point.latitude - p1.latitude) /
                      (p2.latitude - p1.latitude) +
                  p1.longitude)) {
        intersectCount++;
      }
    }
    return (intersectCount % 2 == 1); // Odd = inside, Even = outside
  }
}
