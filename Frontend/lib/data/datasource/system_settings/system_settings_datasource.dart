import 'package:direct_sale/data/api/response/system_setting_response.dart';

abstract class SystemSettingsDataSource {
  Future<List<SystemSettingsResponse>?> fetchSystemSettings();
}
