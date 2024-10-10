class PlaceDetailEntity {
  PlaceResultEntity? result;
  String? status;

  PlaceDetailEntity({
    required this.result,
    required this.status,
  });
}

class PlaceResultEntity {
  List<AddressComponentEntity> addressComponents;
  String? adrAddress;
  String? formattedAddress;
  String? icon;
  String? iconBackgroundColor;
  String? iconMaskBaseUri;
  GeometryEntity? geometryEntity;
  String? name;
  String? placeId;
  String? reference;
  List<String> types;
  String? url;
  int? utcOffset;

  PlaceResultEntity({
    required this.addressComponents,
    required this.adrAddress,
    required this.formattedAddress,
    required this.icon,
    required this.iconBackgroundColor,
    required this.iconMaskBaseUri,
    required this.geometryEntity,
    required this.name,
    required this.placeId,
    required this.reference,
    required this.types,
    required this.url,
    required this.utcOffset,
  });
}

class AddressComponentEntity {
  String? longName;
  String? shortName;
  List<String> types;

  AddressComponentEntity({
    required this.longName,
    required this.shortName,
    required this.types,
  });
}


class GeometryEntity {
  LocationEntity? location;
  ViewportEntity? viewport;

  GeometryEntity({this.location, this.viewport});
}

class LocationEntity {
  double? lat;
  double? lng;

  LocationEntity({this.lat, this.lng});

}

class ViewportEntity {
  LocationEntity? northeast;
  LocationEntity? southwest;

  ViewportEntity({this.northeast, this.southwest});
}
