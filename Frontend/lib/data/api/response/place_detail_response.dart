class PlaceDetailResponse {
  PlaceResultResponse? result;
  String? status;

  PlaceDetailResponse({
    this.result,
    this.status,
  });

  factory PlaceDetailResponse.fromJson(Map<String, dynamic> json) =>
      PlaceDetailResponse(
        result: json["result"] == null
            ? null
            : PlaceResultResponse.fromJson(json["result"]),
        status: json["status"],
      );
}

class PlaceResultResponse {
  List<AddressComponentResponse>? addressComponents;
  String? adrAddress;
  String? formattedAddress;
  GeometryResponse? geometry;
  String? icon;
  String? iconBackgroundColor;
  String? iconMaskBaseUri;
  String? name;
  String? placeId;
  String? reference;
  List<String>? types;
  String? url;
  int? utcOffset;

  PlaceResultResponse({
    this.addressComponents,
    this.adrAddress,
    this.formattedAddress,
    this.icon,
    this.iconBackgroundColor,
    this.geometry,
    this.iconMaskBaseUri,
    this.name,
    this.placeId,
    this.reference,
    this.types,
    this.url,
    this.utcOffset,
  });

  factory PlaceResultResponse.fromJson(Map<String, dynamic> json) =>
      PlaceResultResponse(
        addressComponents: json["address_components"] == null
            ? []
            : List<AddressComponentResponse>.from(json["address_components"]!
            .map((x) => AddressComponentResponse.fromJson(x))),
        adrAddress: json["adr_address"],
        formattedAddress: json["formatted_address"],
        geometry: json["geometry"] == null ? null : GeometryResponse.fromJson(json['geometry']),
        icon: json["icon"],
        iconBackgroundColor: json["icon_background_color"],
        iconMaskBaseUri: json["icon_mask_base_uri"],
        name: json["name"],
        placeId: json["place_id"],
        reference: json["reference"],
        types: json["types"] == null
            ? []
            : List<String>.from(json["types"]!.map((x) => x)),
        url: json["url"],
        utcOffset: json["utc_offset"],
      );
}

class AddressComponentResponse {
  String? longName;
  String? shortName;
  List<String>? types;

  AddressComponentResponse({
    this.longName,
    this.shortName,
    this.types,
  });

  factory AddressComponentResponse.fromJson(Map<String, dynamic> json) =>
      AddressComponentResponse(
        longName: json["long_name"],
        shortName: json["short_name"],
        types: json["types"] == null
            ? []
            : List<String>.from(json["types"]!.map((x) => x)),
      );
}

class GeometryResponse {
  LocationResponse? location;
  ViewportResponse? viewport;

  GeometryResponse({this.location, this.viewport});

  GeometryResponse.fromJson(Map<String, dynamic> json) {
    location = json['location'] != null
        ?  LocationResponse.fromJson(json['location'])
        : null;
    viewport = json['viewport'] != null
        ?  ViewportResponse.fromJson(json['viewport'])
        : null;
  }

}

class LocationResponse {
  double? lat;
  double? lng;

  LocationResponse({this.lat, this.lng});

  LocationResponse.fromJson(Map<String, dynamic> json) {
    lat = json['lat'];
    lng = json['lng'];
  }
}

class ViewportResponse {
  LocationResponse? northeast;
  LocationResponse? southwest;

  ViewportResponse({this.northeast, this.southwest});

  ViewportResponse.fromJson(Map<String, dynamic> json) {
    northeast = json['northeast'] != null
        ? LocationResponse.fromJson(json['northeast'])
        : null;
    southwest = json['southwest'] != null
        ? LocationResponse.fromJson(json['southwest'])
        : null;
  }
}