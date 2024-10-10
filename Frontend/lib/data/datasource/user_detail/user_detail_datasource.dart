
import 'package:smart_form_deployment/data/api/response/user_detail_response.dart';

abstract class UserDetailDataSource {
  Future<UserDetailResponse?> getDetailUsers();
}