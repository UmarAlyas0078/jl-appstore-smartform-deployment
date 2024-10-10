import '../../api/request/search_place_request.dart';
import '../../api/response/place_detail_response.dart';
import '../../api/response/search_place_response.dart';

abstract class AddressDatasource {
  Future<SearchPlaceResponse?> makeAddressSuggestion(SearchPlaceRequest request);

  Future<PlaceDetailResponse?> getPlaceDetailById(String placeId);
}