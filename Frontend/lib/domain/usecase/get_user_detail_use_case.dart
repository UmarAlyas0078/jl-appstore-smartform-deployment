import 'package:smart_form_deployment/domain/entity/user_detail_entity.dart';
import 'package:smart_form_deployment/domain/repositories/user_detail_repository.dart';

import 'base_usecase.dart';

class GetUserDetailUseCase implements ParamUseCase<UserDetailEntity?, void> {
  final UserDetailRepository repository;

  GetUserDetailUseCase({required this.repository});

  @override
  Future<UserDetailEntity?> execute(void params) async {
    final userDetails = await repository.getUserDetails();
    return userDetails;
  }
}
