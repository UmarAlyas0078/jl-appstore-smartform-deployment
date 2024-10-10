
import '../../entity/error_entity.dart';
import '../../entity/place_detail_entity.dart';
import '../../repositories/address_repository.dart';
import '../base_usecase.dart';

class GetPlaceDetailUseCase implements ParamUseCase<PlaceDetailEntity?, String> {
  final AddressRepository repository;

  GetPlaceDetailUseCase({required this.repository});

  @override
  Future<PlaceDetailEntity?> execute(String params) async {
    try {
      final result = await repository.getPlaceDetailById(params);
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
