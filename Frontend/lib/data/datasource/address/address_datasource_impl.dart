import 'package:dio/dio.dart';
import 'package:direct_sale/data/datasource/address/address_datasource.dart';

import '../../../app/config/app_constant.dart';
import '../../../di/config_module.dart';
import '../../api/request/search_place_request.dart';
import '../../api/response/error_response.dart';
import '../../api/response/place_detail_response.dart';
import '../../api/response/search_place_response.dart';

class AddressDatasourceImpl with ConfigModule implements AddressDatasource {
  final dio = Dio(
    BaseOptions(
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          "Access-Control-Allow-Origin": "*",
          "Access-Control-Allow-Credentials": true,
          "Access-Control-Allow-Headers":
              "Origin,Content-Type,X-Amz-Date,Authorization,X-Api-Key,X-Amz-Security-Token,locale",
          "Access-Control-Allow-Methods": "GET, POST, PUT, DELETE"
        }),
  );

  @override
  Future<SearchPlaceResponse?> makeAddressSuggestion(SearchPlaceRequest request) async {
    print('makeAddressSuggestion: ${request.input}');
    String requestUrl =
        '${ApiConstants.groundUrl}?input=${request.input}&key=${appConfig.googleApiKey}&sessiontoken=${request.tokenFroSession}';
    try {
      final response = await dio.get(requestUrl);
      print(response.data);
      if (response.statusCode == 200) {
        return SearchPlaceResponse.fromJson(response.data);
      }
      return null;
    } on DioException catch (e) {
      throw BaseErrorResponse.fromDioException(e);
    }
  }

  @override
  Future<PlaceDetailResponse?> getPlaceDetailById(String placeId) async {
    String requestUrl = '${ApiConstants.placeUrl}?place_id=$placeId&key=${appConfig.googleApiKey}';
    try {
      final response = await dio.get(requestUrl);
      if (response.statusCode == 200) {
        return PlaceDetailResponse.fromJson(response.data);
      }

      throw BaseErrorResponse.unknownError();
    } on DioException catch (e) {
      throw BaseErrorResponse.fromDioException(e);
    }
  }
}
