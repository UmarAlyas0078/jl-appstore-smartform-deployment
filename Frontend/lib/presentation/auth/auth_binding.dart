import 'package:smart_form_deployment/domain/usecase/get_user_detail_use_case.dart';
import 'package:smart_form_deployment/presentation/auth/auth_controller.dart';
import 'package:get/get.dart';

import '../../di/client_module.dart';
import '../../di/config_module.dart';
import '../../di/datasource_module.dart';
import '../../di/repository_module.dart';

class AuthBinding extends Bindings
    with ClientModule, DatasourceModule, RepositoryModule, ConfigModule {
  @override
  void dependencies() {
    Get.lazyPut(
      () => AuthController(
          getUserDetailUseCase: GetUserDetailUseCase(
        repository: userDetailRepository,
      )),
    );
  }
}
