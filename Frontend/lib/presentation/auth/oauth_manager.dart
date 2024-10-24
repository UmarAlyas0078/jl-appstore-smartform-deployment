import 'dart:convert';
import 'dart:html'; // To handle browser redirects
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:oauth2/oauth2.dart' as oauth2;
import 'package:smart_form_deployment/app/services/app_storage.dart';
import 'package:smart_form_deployment/di/client_module.dart';

import '../../app/config/app_routes.dart';

class OAuth2ClientManager with ClientModule {
  static final OAuth2ClientManager instance = OAuth2ClientManager._internal();

  factory OAuth2ClientManager() {
    return instance;
  }

  OAuth2ClientManager._internal();

  final authorizationEndpoint = Uri.parse(
      'https://staging-identityservice.joblogic.com/connect/authorize');
  final tokenEndpoint =
      Uri.parse('https://staging-identityservice.joblogic.com/connect/token');
  final redirectUrl = Uri.parse(
      'https://jlstgsmartformdeploymentapi-01.azurewebsites.net/auth/callback');
  final clientId = 'smart_form_deployment';
  final scopes = [
    'openid',
    'profile',
    'email',
    'offline_access',
    'SmartFormDeploymentApi'
  ];

  oauth2.Client? _client;
  oauth2.AuthorizationCodeGrant? _grant;

  // Start authentication by redirecting to the authorization server
  Future<void> authenticate() async {
    final oauthCodeVerifier = AppStorage.instance.oauthCodeVerifier;
    String? codeVerifier = '';
    if (oauthCodeVerifier?.isNotEmpty == true) {
      codeVerifier = oauthCodeVerifier;
    } else {
      codeVerifier = generateCodeVerifier();
      AppStorage.instance.setOauthCodeVerifier(codeVerifier);
    }

    final accessToken =
        identityService.decryptAES(AppStorage.instance.accessToken);
    final refreshToken =
        identityService.decryptAES(AppStorage.instance.refreshToken);
    final tokenExpiry = AppStorage.instance.expiryDate;

    if (accessToken.isNotEmpty &&
        refreshToken.isNotEmpty &&
        tokenExpiry != null) {
      final credentials = oauth2.Credentials(
        accessToken,
        refreshToken: refreshToken,
        expiration: DateTime.parse(tokenExpiry),
        scopes: scopes,
        tokenEndpoint: tokenEndpoint,
      );
      _client = oauth2.Client(credentials, identifier: clientId);
      final bool isExpired = _checkIfTokenExpired(tokenExpiry);
      if (isExpired) {
        await _grantForUser(codeVerifier!);
      } else {
        Get.offAllNamed(AppRoutes.home);
      }
    } else {
      await _grantForUser(codeVerifier!);
    }
  }

  Future<void> _grantForUser(String codeVerifier) async {
    await recreateGrant(codeVerifier);
    final authorizationUrl =
        _grant?.getAuthorizationUrl(redirectUrl, scopes: scopes);

    Map<String, String>? params = authorizationUrl
        ?.queryParameters; // query parameters automatically populated
    var codeChallenge = params?['code_challenge'];
    var clientId = params?['client_id'];
    var redirectUri = params?['redirect_uri'];
    var scope = params?['scope'];
    var codeChallengeMethod = params?['code_challenge_method'];
    var responseType = params?['response_type'];
    final customParams = {
      'ReturnUrl':
          '/connect/authorize/callback?client_id=$clientId&redirect_uri=$redirectUri&response_type=$responseType&scope=$scope&code_challenge=$codeChallenge&code_challenge_method=$codeChallengeMethod',
    };

    final modifiedAuthorizationUrl = authorizationUrl?.replace(
        queryParameters: {
          ...authorizationUrl.queryParametersAll,
          ...customParams
        });

    window.location.href = modifiedAuthorizationUrl.toString();
  }

  Future<void> recreateGrant(String codeVerifier) async {
    _grant = oauth2.AuthorizationCodeGrant(
        clientId, authorizationEndpoint, tokenEndpoint,
        secret: null, codeVerifier: codeVerifier);
  }

  // Handle the callback (after the user is redirected back)
  Future<void> handleCallback({
    required Uri redirectUri,
    required String? codeVerifier,
    required Function(String? accessToken)
        onSuccessGetToken, // Add callback function
  }) async {
    final authorizationCode = redirectUri.queryParameters['code'];
    final payload = {
      'grant_type': 'authorization_code',
      'code': authorizationCode,
      'redirect_uri': redirectUrl.toString(),
      'client_id': clientId,
      'scope': 'openid+profile+email+offline_access+SmartFormDeploymentApi',
      'code_verifier': codeVerifier
    };

    final response = await http.post(
      tokenEndpoint,
      headers: {'Content-Type': 'application/x-www-form-urlencoded'},
      body: payload,
    );
    if (response.statusCode == 200) {
      Map<String, dynamic> tokenRes = jsonDecode(response.body);
      final credential = oauth2.Credentials(
        tokenRes['access_token'],
        refreshToken: tokenRes['refresh_token'],
        expiration:
            DateTime.now().add(Duration(seconds: tokenRes['expires_in'])),
        scopes: scopes,
        tokenEndpoint: tokenEndpoint,
      );
      _client = oauth2.Client(credential, identifier: clientId, secret: null);
      final credentials = _client?.credentials;

      // Encrypt/decrypt token before storing
      final encryptedToken =
          identityService.encryptAES(credentials?.accessToken);
      final encryptedRefreshToken =
          identityService.encryptAES(credentials?.refreshToken);
      await AppStorage.instance.setAccessToken(encryptedToken);
      await AppStorage.instance.setRefreshToken(encryptedRefreshToken);
      await AppStorage.instance
          .setExpiryDate(credentials?.expiration?.toIso8601String() ?? '');

      if (kDebugMode) {
        print('Access Token: ${_client?.credentials.accessToken}');
        print('Authentication successful!');
      }

      final payload = {
        'grant_type': 'refresh_token',
        'client_id': clientId,
        'refresh_token': tokenRes['refresh_token']
      };

      final responseRefreshToken = await _client?.post(
        tokenEndpoint,
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: payload,
      );

      if (responseRefreshToken?.statusCode == 200) {
        onSuccessGetToken(credentials?.accessToken);
      }
    } else {
      if (kDebugMode) {
        print('Failed to obtain access token: ${response.body}');
      }
    }
  }

  bool _checkIfTokenExpired(String? dateString) {
    if (dateString == null || dateString.isEmpty) {
      return true;
    }

    try {
      DateTime inputDate = DateTime.parse(dateString);
      DateTime currentDate = DateTime.now();
      return inputDate.isBefore(currentDate);
    } catch (e) {
      return true;
    }
  }

  // Make authenticated requests
  Future<http.Response> get(Uri url) async {
    if (_client != null) {
      return _client!.get(url);
    } else {
      throw Exception("Client not authenticated");
    }
  }

  bool isTokenExpired() {
    if (_client == null || _client!.credentials.expiration == null) {
      return true; // Consider expired if there's no token or no expiration info
    }
    return DateTime.now().isAfter(_client!.credentials.expiration!);
  }

  static const String _charset =
      'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-._~';

  String generateCodeVerifier() => List.generate(
        128,
        (i) => _charset[Random.secure().nextInt(_charset.length)],
      ).join();
}
