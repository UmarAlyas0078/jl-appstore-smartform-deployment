
import '../../domain/entity/place_detail_entity.dart';
import '../../domain/entity/search_place_entity.dart';
import '../api/response/place_detail_response.dart';
import '../api/response/search_place_response.dart';

class SearchPlaceMapper {
  static PlaceDetailEntity toPlaceDetailEntity(PlaceDetailResponse response) {
    return PlaceDetailEntity(
        result: response.result != null
            ? toPlaceResultEntity(response.result!)
            : null,
        status: response.status);
  }

  static PlaceResultEntity toPlaceResultEntity(PlaceResultResponse response) {
    return PlaceResultEntity(
      addressComponents: response.addressComponents != null
          ? response.addressComponents!
              .map((e) => toAddressComponentEntity(e))
              .toList()
          : [],
      adrAddress: response.adrAddress,
      formattedAddress: response.formattedAddress,
      icon: response.icon,
      iconBackgroundColor: response.iconBackgroundColor,
      iconMaskBaseUri: response.iconMaskBaseUri,
      name: response.name,
      placeId: response.placeId,
      geometryEntity: response.geometry != null
          ? toGeometryEntity(response.geometry!)
          : null,
      reference: response.reference,
      types: response.types != null ? response.types! : [],
      url: response.url,
      utcOffset: response.utcOffset,
    );
  }

  static AddressComponentEntity toAddressComponentEntity(
      AddressComponentResponse response) {
    return AddressComponentEntity(
      longName: response.longName,
      shortName: response.shortName,
      types: response.types != null ? response.types! : [],
    );
  }

  static SearchPlaceEntity toSearchPlaceEntity(SearchPlaceResponse response) {
    return SearchPlaceEntity(
      predictions: response.predictions != null
          ? response.predictions!.map((e) => toPredictionEntity(e)).toList()
          : [],
      status: response.status,
    );
  }

  static PredictionEntity toPredictionEntity(PredictionResponse response) {
    return PredictionEntity(
      description: response.description,
      matchedSubstrings: response.matchedSubstrings != null
          ? response.matchedSubstrings!
              .map((e) => toMatchedSubstringEntity(e))
              .toList()
          : [],
      placeId: response.placeId,
      reference: response.reference,
      structuredFormatting: response.structuredFormatting != null
          ? toStructuredFormattingEntity(response.structuredFormatting!)
          : null,
      terms: response.terms != null
          ? response.terms!.map((e) => toTermEntity(e)).toList()
          : [],
      types: response.types != null ? response.types! : [],
    );
  }

  static StructuredFormattingEntity toStructuredFormattingEntity(
      StructuredFormattingResponse response) {
    return StructuredFormattingEntity(
        mainText: response.mainText,
        secondaryText: response.secondaryText,
        mainTextMatchedSubstrings: response.mainTextMatchedSubstrings != null
            ? response.mainTextMatchedSubstrings!
                .map((e) => toMatchedSubstringEntity(e))
                .toList()
            : []);
  }

  static MatchedSubstringEntity toMatchedSubstringEntity(
      MatchedSubstringResponse response) {
    return MatchedSubstringEntity(
        offset: response.offset, length: response.length);
  }

  static TermEntity toTermEntity(TermResponse response) {
    return TermEntity(offset: response.offset, value: response.value);
  }

  static GeometryEntity toGeometryEntity(GeometryResponse response) {
    return GeometryEntity(
      location: response.location != null
          ? toLocationEntity(response.location!)
          : null,
      viewport: response.viewport != null
          ? toViewportEntity(response.viewport!)
          : null,
    );
  }

  static LocationEntity toLocationEntity(LocationResponse response) {
    return LocationEntity(
      lat: response.lat,
      lng: response.lng,
    );
  }

  static ViewportEntity toViewportEntity(ViewportResponse response) {
    return ViewportEntity(
      northeast: response.northeast != null
          ? toLocationEntity(response.northeast!)
          : null,
      southwest: response.southwest != null
          ? toLocationEntity(response.southwest!)
          : null,
    );
  }
}
