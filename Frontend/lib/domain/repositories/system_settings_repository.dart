import 'package:direct_sale/domain/entity/system_settings_entity.dart';

abstract class SystemSettingsRepository {
  Future<List<SystemSettingsEntity?>> getSystemSettings();
}
