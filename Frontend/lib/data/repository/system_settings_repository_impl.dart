import 'package:direct_sale/data/datasource/system_settings/system_settings_datasource.dart';
import 'package:direct_sale/domain/entity/system_settings_entity.dart';
import 'package:direct_sale/domain/repositories/system_settings_repository.dart';

import '../../domain/entity/error_entity.dart';
import '../api/response/error_response.dart';
import '../mapper/exception_mapper.dart';

class SystemSettingsRepositoryImpl implements SystemSettingsRepository {
  final SystemSettingsDataSource dataSource;

  SystemSettingsRepositoryImpl({required this.dataSource});

  @override
  Future<List<SystemSettingsEntity?>> getSystemSettings() async {
    try {
      final response = await dataSource.fetchSystemSettings();
      if (response == null) {
        throw BaseErrorEntity.noData();
      } else {
        return response.map((site) => SystemSettingsEntity()).toList();
      }
    } on BaseErrorResponse catch (error) {
      throw ExceptionMapper.toBaseErrorEntity(error);
    }
  }
}
