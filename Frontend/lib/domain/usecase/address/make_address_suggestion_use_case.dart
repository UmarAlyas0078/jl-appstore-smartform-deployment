import '../../../data/api/request/search_place_request.dart';
import '../../entity/error_entity.dart';
import '../../entity/search_place_entity.dart';
import '../../repositories/address_repository.dart';
import '../base_usecase.dart';

class MakeAddressSuggestionUseCase implements ParamUseCase<SearchPlaceEntity?, SearchPlaceRequest> {
  final AddressRepository repository;

  MakeAddressSuggestionUseCase({required this.repository});

  @override
  Future<SearchPlaceEntity?> execute(SearchPlaceRequest params) async {
    try {
      final result = await repository.makeAddressSuggestion(params);
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
