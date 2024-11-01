import 'package:get/get.dart';
import 'package:smart_form_deployment/domain/usecase/get_customer_by_customer_id.dart';

import '../../di/client_module.dart';
import '../../di/config_module.dart';
import '../../di/datasource_module.dart';
import '../../di/repository_module.dart';
import '../../domain/usecase/add_rule_use_case.dart';
import '../../domain/usecase/search_asset_class_use_case.dart';
import '../../domain/usecase/search_customer_use_case.dart';
import '../../domain/usecase/search_job_types_use_case.dart';
import '../../domain/usecase/search_site_use_case.dart';
import '../../domain/usecase/search_trade_use_case.dart';
import 'add_rule_controller.dart';

class AddRuleBinding extends Bindings
    with ClientModule, DatasourceModule, RepositoryModule, ConfigModule {
  @override
  void dependencies() {
    Get.lazyPut(() => AddRuleController(
          searchAssetClassUseCase: SearchAssetClassUseCase(
            assetClassRepository: assetClassRepository,
          ),
          searchCustomerUseCase: SearchCustomerUseCase(
            customerRepository: customerRepository,
          ),
          searchSiteUseCase: SearchSiteUseCase(
            siteRepository: siteRepository,
          ),
          searchTradeUseCase: SearchTradeUseCase(
            tradeRepository: tradeRepository,
          ),
          searchJobTypesUseCase: SearchJobTypesUseCase(
            jobTypesRepository: jobTypeRepository,
          ),
          addRuleUseCase: AddRuleUseCase(
            repository: ruleRepository,
          ),
          getCustomerByCustomerIdUseCase:
              GetCustomerByCustomerIdUseCase(repository: customerRepository),
        ));
  }
}
