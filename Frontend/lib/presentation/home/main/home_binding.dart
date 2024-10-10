import 'package:smart_form_deployment/di/client_module.dart';
import 'package:smart_form_deployment/di/config_module.dart';
import 'package:smart_form_deployment/di/datasource_module.dart';
import 'package:smart_form_deployment/di/repository_module.dart';
import 'package:smart_form_deployment/domain/usecase/get_user_detail_use_case.dart';
import 'package:smart_form_deployment/presentation/home/main/home_controller.dart';
import 'package:get/get.dart';

class HomeBinding extends Bindings
    with ClientModule, DatasourceModule, RepositoryModule, ConfigModule {
  @override
  void dependencies() {
    Get.lazyPut(
      () => HomeController(
          getUserDetailUseCase:
              GetUserDetailUseCase(repository: userDetailRepository)),
    );
  }
}
