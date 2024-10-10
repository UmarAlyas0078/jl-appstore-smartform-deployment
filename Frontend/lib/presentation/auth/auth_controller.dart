import 'dart:html' as html;

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../app/services/app_storage.dart';
import '../../app/services/identity_service.dart';
import '../../di/client_module.dart';
import '../../domain/usecase/get_user_detail_use_case.dart';

class AuthController extends GetxController with ClientModule {
  AuthController({
    required this.getUserDetailUseCase,
  });

  final AppStorage _appStorage = AppStorage.instance;

  final GetUserDetailUseCase getUserDetailUseCase;

  Future<void> handleRedirect() async {
    try {
      final Uri currentUrl = Uri.parse(html.window.location.href);
      if (currentUrl.queryParameters.containsKey('code')) {
        // OAuth callback URL is present
        final codeVerifier = _appStorage.oauthCodeVerifier;
        await oAuthClientManager.handleCallback(
          redirectUri: currentUrl,
          codeVerifier: codeVerifier,
          onSuccessGetToken: (String? accessToken) {
            _storeEmail(accessToken);
            _handleGetUserDetails();
          },
        );
        if (kDebugMode) {
          print('OAuth2 callback handled successfully');
        }
      } else {
        if (kDebugMode) {
          print('OAuth2 authentication initiated');
          Get.offAllNamed('/home');
        }
      }
    } catch (error, stackTrace) {
      // Log the error and stack trace for better debugging
      if (kDebugMode) {
        print('Error handling OAuth2 callback: $error');
        print('Stack trace: $stackTrace');
      }
    }
  }

  Future<void> _handleGetUserDetails() async {
    await getUserDetailUseCase.execute(null);
    Get.offAllNamed('/home');
  }

  Future<void> _storeEmail(String? credentialAccessToken) async {
    final accessToken = credentialAccessToken;
    if (accessToken != null) {
      try {
        final Map<String, dynamic> tokenPayload =
            identityService.decodeJwtPayload(accessToken);
        final email = TokenPayload.fromJson(tokenPayload).email;
        await AppStorage.instance.setEmail(email);
      } catch (e) {
        e.printError();
      }
    }
  }
}
