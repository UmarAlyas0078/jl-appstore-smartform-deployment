import 'package:direct_sale/domain/entity/user_detail_entity.dart';

abstract class UserDetailRepository {
  Future<UserDetailEntity> getUserDetails();
}
