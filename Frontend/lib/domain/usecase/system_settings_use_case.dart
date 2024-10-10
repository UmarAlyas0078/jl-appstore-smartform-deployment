import 'package:direct_sale/domain/entity/system_settings_entity.dart';
import 'package:direct_sale/domain/repositories/system_settings_repository.dart';

import '../entity/error_entity.dart';
import 'base_usecase.dart';

class FetchSystemSettingUseCase implements NoParamUseCase<List<SystemSettingsEntity?>> {
  final SystemSettingsRepository repository;

  FetchSystemSettingUseCase({required this.repository});

  @override
  Future<List<SystemSettingsEntity?>> execute() async {
    try {
      final sites = await repository.getSystemSettings();
      return sites;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
