import 'package:direct_sale/di/client_module.dart';
import 'package:direct_sale/di/config_module.dart';
import 'package:direct_sale/di/datasource_module.dart';
import 'package:direct_sale/di/repository_module.dart';
import 'package:direct_sale/domain/usecase/get_user_detail_use_case.dart';
import 'package:direct_sale/presentation/home/main/home_controller.dart';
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
