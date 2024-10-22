import 'package:smart_form_deployment/domain/entity/asset_class_entity.dart';

abstract class AssetClassRepository {
  Future<List<AssetClassEntity>> getJobTypesList(String searchFilter);
}
