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
