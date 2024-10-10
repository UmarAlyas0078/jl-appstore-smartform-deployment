import 'package:smart_form_deployment/data/datasource/user_detail/user_detail_datasource.dart';
import 'package:smart_form_deployment/data/mapper/user_detail_mapper.dart';
import 'package:smart_form_deployment/domain/entity/user_detail_entity.dart';
import 'package:smart_form_deployment/domain/repositories/user_detail_repository.dart';

import '../../domain/entity/error_entity.dart';
import '../api/response/error_response.dart';
import '../mapper/exception_mapper.dart';

class UserDetailRepositoryImpl extends UserDetailRepository {
  UserDetailRepositoryImpl({required this.userDetailDataSource});

  final UserDetailDataSource userDetailDataSource;

  @override
  Future<UserDetailEntity> getUserDetails() async {
    try {
      final response = await userDetailDataSource.getDetailUsers();
      if (response == null) {
        throw BaseErrorEntity.noData();
      } else {
        final userDetail = UserDetailMapper.toUserDetailEntity(response);
        return userDetail;
      }
    } on BaseErrorResponse catch (error) {
      throw ExceptionMapper.toBaseErrorEntity(error);
    }
  }
}
