import 'dart:io';
import 'package:dio/dio.dart';
import 'package:smart_form_deployment/di/config_module.dart';

class BaseQueryInterceptor extends InterceptorsWrapper with ConfigModule {
  static const _bearer = 'Bearer';
  static const _contentType = 'content-type';
  static const _applicationJson = 'application/json';
  static const _authorization = 'Authorization';
  // static const _jlMobileUserId = 'x-jl-mobile-user-id';
  // static const _jlMobileTenantId = 'x-jl-tenant-id';

  static const _jlMobileUserId = 'x-jl-user-id';
  static const _jlMobileTenantId = 'x-jl-tenant-id';
  //static const _jlMobileCustomerId = 'CustomerId';

  /// Base domain
  String get baseDomain => appConfig.baseDomain;

  /// Access token
  String? get accessToken => appConfig.accessToken;

  /// User id
  int? get userId => appConfig.userId;

  /// Tenant id
  String? get tenantId => appConfig.tenantId;

  /// Customer id
  String? get customerId => appConfig.customerId;

  /// Expect response json
  final bool expectResponseJson;

  /// Ignore token
  final bool ignoreToken;

  /// Ignore connection
  final bool ignoreConnection;

  /// Dio
  final Dio dio;

  BaseQueryInterceptor({
    required this.dio,
    this.expectResponseJson = false,
    this.ignoreConnection = false,
    this.ignoreToken = false,
  });

  @override
  Future onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    if (!ignoreToken && accessToken != null) {
      options.headers.addAll(<String, String>{_authorization: '$accessToken'});
      options.headers.addAll(<String, String>{'Access-Control-Allow-Origin': '*'});
    }
    if (userId != null) {
      options.headers.addAll(<String, String>{_jlMobileUserId: '$userId'});
    }
    if (tenantId != null) {
      options.headers.addAll(<String, String>{_jlMobileTenantId: '$tenantId'});
    }
    // if (customerId != null) {
    //   options.headers.addAll(<String, String>{_jlMobileCustomerId: '$customerId'});
    // }
    return super.onRequest(options.copyWith(baseUrl: baseDomain), handler);
  }

  @override
  Future onResponse(Response response, ResponseInterceptorHandler handler) async {
    final isInValidAuthResponse = await _isInValidAuthenticationResponse(response);
    if (isInValidAuthResponse) {
      final requestOptions = response.requestOptions;
      final newAccessToken = await _getRefreshToken();
      if (newAccessToken != null) {
        dio.options.headers[_authorization] = '$_bearer $newAccessToken';
        final newResponse = await dio.request<dynamic>(
          requestOptions.path,
          options: Options(extra: requestOptions.extra, method: requestOptions.method),
          cancelToken: requestOptions.cancelToken,
          onReceiveProgress: requestOptions.onReceiveProgress,
          data: requestOptions.data,
          queryParameters: requestOptions.queryParameters,
        );
        if (newResponse.statusCode != HttpStatus.unauthorized) {
          return super.onResponse(newResponse, handler);
        } else {
          throw DioException(
            requestOptions: newResponse.requestOptions,
            response: newResponse,
            type: DioExceptionType.badResponse,
            error: 'Invalid token or current token is expired. Please try logging in again!',
          );
        }
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: 'Cannot obtain the refresh token',
        );
      }
    }
    if (!isResponseOkButNoContent(response) && expectResponseJson) {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        type: DioExceptionType.badResponse,
        error: 'Response format is not a json response',
      );
    }
    return super.onResponse(response, handler);
  }

  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (!err.shouldRetry || err.badRequest) {
      return super.onError(err, handler);
    }
    final requestOptions = err.requestOptions;
    final newAccessToken = await _getRefreshToken();
    if (newAccessToken != null) {
      dio.options.headers[_authorization] = '$_bearer $newAccessToken';
      try {
        final response = await dio.request<dynamic>(
          requestOptions.path,
          options: Options(extra: requestOptions.extra, method: requestOptions.method),
          cancelToken: requestOptions.cancelToken,
          onReceiveProgress: requestOptions.onReceiveProgress,
          data: requestOptions.data,
          queryParameters: requestOptions.queryParameters,
        );
        if (response.statusCode != HttpStatus.unauthorized &&
            response.statusCode != HttpStatus.badRequest) {
          // In some cases, the badRequest status is using for another logic.
          return handler.resolve(response);
        } else {
          return super.onError(err, handler);
        }
      } on DioException catch (error) {
        return super.onError(error, handler);
      }
    } else {
      return super.onError(err, handler);
    }
  }

  bool isResponseOkButNoContent(Response response) => response.statusCode == HttpStatus.noContent;

  bool? isResponseHeaderTypeJson(Map<String, List<String>> headerMap) {
    return headerMap[_contentType]
        ?.firstWhere((element) => element.contains(_applicationJson), orElse: () => '')
        .contains(_applicationJson);
  }

  Future<bool> _isInValidAuthenticationResponse(Response? response) async {
    return response?.statusCode == HttpStatus.unauthorized ||
        response?.statusCode == HttpStatus.forbidden;
  }

  Future<String?> _getRefreshToken() async {
    const newToken = '';
    return newToken;
  }
}

extension on DioException {
  bool get shouldRetry => response?.statusCode == HttpStatus.unauthorized;

  bool get badRequest => response?.statusCode == HttpStatus.badRequest;
}
