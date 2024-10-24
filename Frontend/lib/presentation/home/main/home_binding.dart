import 'package:get/get.dart';
import 'package:smart_form_deployment/di/client_module.dart';
import 'package:smart_form_deployment/di/config_module.dart';
import 'package:smart_form_deployment/di/datasource_module.dart';
import 'package:smart_form_deployment/di/repository_module.dart';
import 'package:smart_form_deployment/domain/usecase/get_customers_use_case.dart';
import 'package:smart_form_deployment/domain/usecase/get_sites_use_case.dart';
import 'package:smart_form_deployment/presentation/home/main/home_controller.dart';
import 'package:smart_form_deployment/presentation/manage_rules/manage_rules_controller.dart';

import '../../../domain/usecase/delete_form_rule_use_case.dart';
import '../../../domain/usecase/get_assets_class_use_case.dart';
import '../../../domain/usecase/get_form_rules_use_case.dart';
import '../../../domain/usecase/get_job_trade_use_case.dart';
import '../../../domain/usecase/get_job_type_use_case.dart';
import '../../add_rule/add_form/add_form_controller.dart';
import '../../add_rule/add_rule_controller.dart';

class HomeBinding extends Bindings
    with ClientModule, DatasourceModule, RepositoryModule, ConfigModule {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => AddRuleController());
    Get.lazyPut(() => AddFormController());
    Get.lazyPut(
      () => ManageRulesController(
        customersUseCase: GetCustomersUseCase(repository: customersRepository),
        sitesUseCase: GetSitesUseCase(repository: customersRepository),
        jobTypeUseCase: GetJobTypeUseCase(repository: customersRepository),
        tradeUseCase: GetJobTradeUseCase(repository: customersRepository),
        assetsClassUseCase: GetAssetsClassUseCase(repository: customersRepository),
        formRulesUseCase: GetFormRulesUseCase(repository: customersRepository),
        deleteFormRuleUseCase: DeleteFormRuleUseCase(repository: customersRepository),
      ),
    );
  }
}
