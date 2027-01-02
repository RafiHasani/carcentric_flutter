enum OrderStatus { pending, approve, cancel, reject, complet }

extension OrderStatusX on OrderStatus {
  String get label {
    switch (this) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.approve:
        return 'Approved';
      case OrderStatus.cancel:
        return 'Cancelled';
      case OrderStatus.reject:
        return 'Rejected';
      case OrderStatus.complet:
        return 'Completed';
    }
  }
}

enum ImageState { added, deleted }

enum Role { user, provider, admin }

extension UserRole on Role {
  String get role {
    switch (this) {
      case Role.user:
        return 'User';
      case Role.provider:
        return 'Provider';
      case Role.admin:
        return 'Admin';
    }
  }
}

extension ImageStateX on ImageState {
  String get label {
    switch (this) {
      case ImageState.added:
        return 'added';
      case ImageState.deleted:
        return 'deleted';
    }
  }
}

enum CarType {
  notSpecified,
  sedan,
  suv,
  crossover,
  hatchback,
  coupe,
  convertible,
  stationWagon,
  pickupTruck,
  van,
  minivan,
  sportsCar,
  luxury,
  offRoad,
  commercial,
}

extension CarTypeExtension on CarType {
  String get value {
    switch (this) {
      case CarType.notSpecified:
        return 'notSpecified';
      case CarType.sedan:
        return 'sedan';
      case CarType.suv:
        return 'suv';
      case CarType.crossover:
        return 'crossover';
      case CarType.hatchback:
        return 'hatchback';
      case CarType.coupe:
        return 'coupe';
      case CarType.convertible:
        return 'convertible';
      case CarType.stationWagon:
        return 'station_wagon';
      case CarType.pickupTruck:
        return 'pickup_truck';
      case CarType.van:
        return 'van';
      case CarType.minivan:
        return 'minivan';
      case CarType.sportsCar:
        return 'sports_car';
      case CarType.luxury:
        return 'luxury';
      case CarType.offRoad:
        return 'off_road';
      case CarType.commercial:
        return 'commercial';
    }
  }

  String get label {
    switch (this) {
      case CarType.notSpecified:
        return 'notSpecified';
      case CarType.sedan:
        return 'Sedan';
      case CarType.suv:
        return 'SUV';
      case CarType.crossover:
        return 'Crossover';
      case CarType.hatchback:
        return 'Hatchback';
      case CarType.coupe:
        return 'Coupe';
      case CarType.convertible:
        return 'Convertible';
      case CarType.stationWagon:
        return 'Station Wagon';
      case CarType.pickupTruck:
        return 'Pickup Truck';
      case CarType.van:
        return 'Van';
      case CarType.minivan:
        return 'Minivan';
      case CarType.sportsCar:
        return 'Sports Car';
      case CarType.luxury:
        return 'Luxury';
      case CarType.offRoad:
        return 'Off Road';
      case CarType.commercial:
        return 'Commercial';
    }
  }
}

CarType carTypeFromString(String value) {
  return CarType.values.firstWhere(
    (type) => type.value == value,
    orElse: () => CarType.suv,
  );
}

enum FuelType {
  notSpecified('notSpecified', 'notSpecified'),
  petrol('petrol', 'Petrol'),
  diesel('diesel', 'Diesel'),
  electric('electric', 'Electric'),
  hybrid('hybrid', 'Hybrid');

  final String apiValue;
  final String title;

  const FuelType(this.apiValue, this.title);

  static FuelType fromApiValue(String value) {
    return FuelType.values.firstWhere(
      (e) => e.apiValue == value.toLowerCase(),
      orElse: () => FuelType.petrol,
    );
  }
}

enum Drivetrain {
  notSpecified('notSpecified', 'notSpecified'),
  fwd('fwd', 'FWD'),
  rwd('rwd', 'RWD'),
  awd('awd', 'AWD'),
  fourWd('4wd', '4WD');

  final String apiValue;
  final String title;

  const Drivetrain(this.apiValue, this.title);

  static Drivetrain? fromApiValue(String? value) {
    if (value == null) return null;
    for (final e in Drivetrain.values) {
      if (e.apiValue == value.toLowerCase()) return e;
    }
    return null;
  }
}

enum CarFeature {
  camera360('360_camera', '360° Camera', 'assets/icons/360camera.png'),
  ac('ac', 'A/C', 'assets/icons/a:c.png'),
  backupCamera(
    'backup_camera',
    'Backup Camera',
    'assets/icons/backup camera.png',
  ),
  bluetooth('bluetooth', 'Bluetooth', 'assets/icons/bluetooth.png'),
  cruiseControl(
    'cruise_control',
    'Cruise Control',
    'assets/icons/cruisecontrol.png',
  ),
  electricCharging(
    'electric_charging',
    'Electric Charging',
    'assets/icons/electriccharging.png',
  ),
  gps('gps', 'GPS', 'assets/icons/gps.png'),
  heatedSeats('heated_seats', 'Heated Seats', 'assets/icons/heatedseats.png'),
  parkingSensors(
    'parking_sensors',
    'Parking Sensors',
    'assets/icons/image_e44675ef.png',
  ),
  insurance('insurance', 'Insurance', 'assets/icons/insurance.png'),
  keylessEntry(
    'keyless_entry',
    'Keyless Entry',
    'assets/icons/keyless_entry.png',
  ),
  mobileConnect(
    'mobile_connect',
    'Mobile Connect',
    'assets/icons/mobile_connect.png',
  ),
  sunroof('sunroof', 'Sunroof', 'assets/icons/sunroof.png');

  final String apiValue;
  final String title;
  final String assetPath;

  const CarFeature(this.apiValue, this.title, this.assetPath);

  static CarFeature? fromApiValue(String value) {
    for (final e in CarFeature.values) {
      if (e.apiValue == value.toLowerCase()) return e;
    }
    return null;
  }

  bool isEnabledIn(List<String> enabledApiValues) =>
      enabledApiValues.map((v) => v.toLowerCase()).contains(apiValue);
}
