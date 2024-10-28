import 'package:smart_form_deployment/presentation/auth/oauth_manager.dart';

import '../app/services/identity_service.dart';
import '../data/api/api_client/api_client.dart';
import '../data/api/api_client/api_client_type.dart';

mixin ClientModule {
  /// Base API/REST Client
  APIClientType get apiClient {
    return APIClient.apiClient();
  }

  /// Base API/REST Client
  APIClientType get identityApiClient {
    return APIClient.identifyApiClient();
  }

  OAuth2ClientManager get oAuthClientManager {
    return OAuth2ClientManager.instance;
  }

  IdentityService get identityService {
    return IdentityService.instance;
  }

  /// Base API/REST Client
  APIClientType get apiClientIgnoreToken {
    return APIClient.apiClient(
      ignoreToken: true,
    );
  }
}
