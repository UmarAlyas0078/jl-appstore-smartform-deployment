import 'package:smart_form_deployment/domain/entity/user_detail_entity.dart';

abstract class UserDetailRepository {
  Future<UserDetailEntity> getUserDetails();
}
