class Address {
  final String? addressLine1;
  final String? addressLine2;
  final String? city;
  final AddressCoordinate? coordinate;

  const Address({
    this.addressLine1,
    this.addressLine2,
    this.city,
    this.coordinate,
  });

  Map<String, dynamic> toJson() {
    return {
      'addressLine1': addressLine1,
      'addressLine2': addressLine2,
      'city': city,
      'coordinate': coordinate?.toJson(),
    };
  }

  factory Address.fromJson(Map<String, dynamic> json) {
    AddressCoordinate coordinate = .new();
    if (json['coordinate'] != null) {
      coordinate = AddressCoordinate.fromJson(json['coordinate']);
    }
    return Address(
      addressLine1: json['addressLine1'],
      addressLine2: json['addressLine2'],
      city: json['city'],
      coordinate: coordinate,
    );
  }
}

class AddressCoordinate {
  final double? lat;
  final double? lng;

  const AddressCoordinate({this.lat, this.lng});

  factory AddressCoordinate.fromJson(Map<String, dynamic> json) {
    return AddressCoordinate(lat: json['lat'], lng: json['lng']);
  }

  Map<String, dynamic> toJson() {
    return {'lat': lat, 'lng': lng};
  }
}
