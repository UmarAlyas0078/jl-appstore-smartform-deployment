import 'package:smart_form_deployment/domain/entity/asset_class_entity.dart';
import 'package:smart_form_deployment/domain/repositories/asset_class_repository.dart';

import '../entity/error_entity.dart';
import 'base_usecase.dart';

class SearchAssetClassUseCase
    extends ParamUseCase<List<AssetClassEntity>, String> {
  final AssetClassRepository assetClassRepository;

  SearchAssetClassUseCase({required this.assetClassRepository});

  @override
  Future<List<AssetClassEntity>> execute(String params) async {
    try {
      final result = await assetClassRepository.getAssetClass(params);
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
