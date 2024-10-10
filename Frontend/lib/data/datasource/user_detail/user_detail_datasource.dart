
import 'package:direct_sale/data/api/response/user_detail_response.dart';

abstract class UserDetailDataSource {
  Future<UserDetailResponse?> getDetailUsers();
}