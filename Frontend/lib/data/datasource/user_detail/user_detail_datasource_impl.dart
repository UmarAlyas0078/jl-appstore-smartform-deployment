import 'package:dio/dio.dart';
import 'package:direct_sale/app/services/app_storage.dart';
import 'package:direct_sale/data/api/response/user_detail_response.dart';
import 'package:direct_sale/data/datasource/user_detail/user_detail_datasource.dart';

import '../../api/api_client/api_client_type.dart';
import '../../api/response/error_response.dart';

class UserDetailDataSourceImpl implements UserDetailDataSource {
  UserDetailDataSourceImpl({required this.apiClient});

  final APIClientType apiClient;

  @override
  Future<UserDetailResponse?> getDetailUsers() async {
    try {
      final response = await apiClient.getUserDetail(AppStorage.instance.email);
      final userDetailResponse = response.data;
      if (userDetailResponse != null) {
        _storePersonalData(userDetailResponse);
        return userDetailResponse;
      }
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
    return null;
  }

  void _storePersonalData(UserDetailResponse userDetail) {
    AppStorage.instance.setTenantId(userDetail.tenantId);
    AppStorage.instance.setEmail(userDetail.emailAddress);
    AppStorage.instance.setUserId(userDetail.id);
    AppStorage.instance.setUserName(userDetail.name);
    AppStorage.instance.setUserEmail(userDetail.emailAddress);
    AppStorage.instance.setClientName(userDetail.clientName);
  }
}
