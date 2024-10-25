import 'package:dio/dio.dart';
import 'package:smart_form_deployment/app/services/app_storage.dart';
import 'package:smart_form_deployment/data/api/response/user_detail_response.dart';
import 'package:smart_form_deployment/data/datasource/user_detail/user_detail_datasource.dart';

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
      print("AAAAAAA $userDetailResponse");
      if (userDetailResponse != null) {
        _storePersonalData(userDetailResponse.first);
        return userDetailResponse.first;
      }
    } on DioException catch (error) {
      print("AAAAAAA $error");
      throw BaseErrorResponse.handleErrorResponse(error);
    }
    return null;
  }

  void _storePersonalData(UserDetailResponse userDetail) {
    AppStorage.instance.setTenantId(userDetail.tenantId);
    AppStorage.instance.setEmail(userDetail.emailAddress);
    AppStorage.instance.setUserId(2);
    AppStorage.instance.setUserName(userDetail.name ?? '');
    AppStorage.instance.setUserEmail(userDetail.emailAddress);
  }
}
