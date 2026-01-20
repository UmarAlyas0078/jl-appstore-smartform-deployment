
import '../../di/client_module.dart';
import '../environments/environment.dart';
import '../services/app_storage.dart';

mixin AppConfigType {
  /// Base domain
  late String baseDomain;

  late String urlAppOverview;

  /// Access token
  String? accessToken;

  /// User id
  int? userId;

  /// Tenant id
  String? tenantId;

  /// User id
  String? customerId;

  /// api key
  String? googleApiKey;

  /// Identity base url
  late String identifyBaseUrl;
}

class AppConfig with AppConfigType, ClientModule {
  static final AppConfig shared = AppConfig._instance();
  final _appStorage = AppStorage.instance;

  factory AppConfig({required Environment env}) {
    shared.env = env;
    return shared;
  }

  AppConfig._instance();

  Environment? env;

  @override
  String get baseDomain => 'https://jlstgsmartformdeploymentapi-01.azurewebsites.net';

  @override
  String get urlAppOverview => env?.urlAppOverview ?? '';

  @override
  String get accessToken =>
      "Bearer eyJhbGciOiJSUzI1NiIsImtpZCI6IjI1QzMxNTQ5RTJERTI0RkFBRjQ4RUFFQzc5NTQwRjFBNzFCOTY2RjkiLCJ0eXAiOiJKV1QiLCJ4NXQiOiJKY01WU2VMZUpQcXZTT3JzZVZRUEduRzVadmsifQ.eyJuYmYiOjE3MjYxMTYzNDMsImV4cCI6MTcyNjE0NTE0MywiaXNzIjoiaHR0cHM6Ly91YXRpZGVudGl0eXNlcnZlci5qb2Jsb2dpYy5jb20iLCJhdWQiOlsiaHR0cHM6Ly91YXRpZGVudGl0eXNlcnZlci5qb2Jsb2dpYy5jb20vcmVzb3VyY2VzIiwiZGlyZWN0X3NhbGVfYXBpIiwiSkxNb2JpbGUuU2VydmljZSIsIkpMTW9iaWxlLldlYkFwaSIsIkpMTW9iaWxlLldvcmtmbG93U2VydmljZSJdLCJjbGllbnRfaWQiOiJKTE1vYmlsZS5BcHAiLCJzdWIiOiIyNmY5NGM1NC0yNjllLTQ5YTAtYTM2OC1lZDAwODlmYzU0NTgiLCJhdXRoX3RpbWUiOjE3MjYxMTYzNDMsImlkcCI6ImxvY2FsIiwibmFtZSI6IkggQW5kciIsImpsX2FwcGxpY2F0aW9ucyI6WyJqbF9tb2JpbGUiLCJqbF93ZWIiXSwiZW1haWwiOiJob2FuZ24rdV9hbmRyQGpvYmxvZ2ljLmNvbSIsInNjb3BlIjpbIkRpcmVjdFNhbGVBcGkiLCJKTE1vYmlsZS5TZXJ2aWNlIiwiSkxNb2JpbGUuV2ViQXBpIiwiSkxNb2JpbGUuV29ya2Zsb3dTZXJ2aWNlIiwib2ZmbGluZV9hY2Nlc3MiXSwiYW1yIjpbInBhc3N3b3JkIl19.wBxJYGRhDt6ZG1ljdJ1SE1TzYNfEiKYrVNsEd3QL17q58EF5TV8Q8u2XGNtjZzMS3P6dEXlvlwNoXIuAwGbP8mCB6omVXzs95KvFbvpOACFmjl5l-Cpp9a4My4iu6XN1KsMZV2aw2w870BbUpr8XolpwxwtnyfzKN0g0wuuluSx83aTtajtS9KHme_5UjutmrPlkjBoAnS9jtXtMc2L0lKxnDwoWoxYvoSyRCWP-DPUBzYaCpz2RGfZnDg693r-Npwt09bTzah_Udc_7NZjpP7IjCUnzzZNqzUsWx7fkUXGZS21rtSTj7Hw8qSMY_nblo-3ooZ6ztx3rcp-3TfgFCQ";

  @override
  int get userId => 2;

  @override
  String get tenantId => 'deaf7b2c-2af5-4105-8908-4bfba4c23711';

  @override
  String get customerId => _appStorage.customerId ?? '';

  @override
  String get googleApiKey => env?.googleApiKey ?? '';
}
