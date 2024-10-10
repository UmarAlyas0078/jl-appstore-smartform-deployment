import 'package:direct_sale/domain/entity/user_detail_entity.dart';
import 'package:direct_sale/domain/repositories/user_detail_repository.dart';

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
