import 'package:direct_sale/data/api/response/error_response.dart';
import 'package:direct_sale/data/datasource/address/address_datasource.dart';

import '../../domain/entity/error_entity.dart';
import '../../domain/entity/place_detail_entity.dart';
import '../../domain/entity/search_place_entity.dart';
import '../../domain/repositories/address_repository.dart';
import '../api/request/search_place_request.dart';
import '../mapper/search_place_mapper.dart';

class AddressRepositoryImpl implements AddressRepository {
  final AddressDatasource dataSource;

  AddressRepositoryImpl({required this.dataSource});

  @override
  Future<SearchPlaceEntity?> makeAddressSuggestion(SearchPlaceRequest request) async {
    try {
      final response = await dataSource.makeAddressSuggestion(request);
      if (response != null) {
        return SearchPlaceMapper.toSearchPlaceEntity(response);
      }

      throw BaseErrorEntity.noData();
    } catch (_) {
      throw BaseErrorResponse.unknownError();
    }
  }

  @override
  Future<PlaceDetailEntity?> getPlaceDetailById(String placeId) async {
    try {
      final response = await dataSource.getPlaceDetailById(placeId);
      if (response != null) {
        return SearchPlaceMapper.toPlaceDetailEntity(response);
      }

      throw BaseErrorEntity.noData();
    } catch (_) {
      throw BaseErrorResponse.unknownError();
    }
  }
}
