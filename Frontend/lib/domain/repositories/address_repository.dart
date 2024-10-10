import '../../data/api/request/search_place_request.dart';
import '../entity/place_detail_entity.dart';
import '../entity/search_place_entity.dart';

abstract class AddressRepository {
  Future<SearchPlaceEntity?> makeAddressSuggestion(SearchPlaceRequest request);

  Future<PlaceDetailEntity?> getPlaceDetailById(String placeId);
}
