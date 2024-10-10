import 'dart:html' as html;

import 'package:direct_sale/di/client_module.dart';
import 'package:direct_sale/domain/entity/all_invoice_entity.dart';
import 'package:direct_sale/domain/usecase/get_user_detail_use_case.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../app/services/app_storage.dart';
import '../../../app/services/identity_service.dart';

class HomeController extends GetxController with ClientModule {
  HomeController({
    required this.getUserDetailUseCase,
  });

  var showSuccessMessage = false.obs;
  final AppStorage _appStorage = AppStorage.instance;
  var isRedirecting = false.obs;
  var expandedItemList = <AllInvoiceEntity>[].obs;

  final GetUserDetailUseCase getUserDetailUseCase;

  @override
  void onInit() {
    super.onInit();
    // _handleRedirect();
  }

  Future<void> _handleRedirect() async {
    isRedirecting.value = true;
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

        final newUrl = Uri.parse('/home');
        html.window.history.replaceState(null, '', newUrl.toString());
      } else {
        // No code, initiate authentication
        if (kDebugMode) {
          print('OAuth2 authentication initiated');
        }
      }
    } catch (error, stackTrace) {
      // Log the error and stack trace for better debugging
      if (kDebugMode) {
        print('Error handling OAuth2 callback: $error');
        print('Stack trace: $stackTrace');
      }
    } finally {
      isRedirecting.value = false;
    }
  }

  Future<void> _handleGetUserDetails() async {
    await getUserDetailUseCase.execute(null);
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
