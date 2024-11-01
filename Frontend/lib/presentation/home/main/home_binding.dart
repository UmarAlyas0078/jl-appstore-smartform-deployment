import 'package:get/get.dart';
import 'package:smart_form_deployment/di/client_module.dart';
import 'package:smart_form_deployment/di/config_module.dart';
import 'package:smart_form_deployment/di/datasource_module.dart';
import 'package:smart_form_deployment/di/repository_module.dart';
import 'package:smart_form_deployment/domain/usecase/get_customer_by_customer_id.dart';
import 'package:smart_form_deployment/domain/usecase/get_customers_use_case.dart';
import 'package:smart_form_deployment/domain/usecase/get_sites_use_case.dart';
import 'package:smart_form_deployment/domain/usecase/add_rule_use_case.dart';
import 'package:smart_form_deployment/domain/usecase/get_company_form_use_case.dart';
import 'package:smart_form_deployment/domain/usecase/get_industry_use_case.dart';
import 'package:smart_form_deployment/presentation/home/main/home_controller.dart';
import 'package:smart_form_deployment/presentation/manage_rules/manage_rules_controller.dart';

import '../../../domain/usecase/delete_form_rule_use_case.dart';
import '../../../domain/usecase/get_assets_class_use_case.dart';
import '../../../domain/usecase/get_form_rules_use_case.dart';
import '../../../domain/usecase/get_job_trade_use_case.dart';
import '../../../domain/usecase/get_job_type_use_case.dart';
import '../../../domain/usecase/search_asset_class_use_case.dart';
import '../../../domain/usecase/search_customer_use_case.dart';
import '../../../domain/usecase/search_job_types_use_case.dart';
import '../../../domain/usecase/search_site_use_case.dart';
import '../../../domain/usecase/search_trade_use_case.dart';
import '../../add_rule/add_form/add_form_controller.dart';
import '../../add_rule/add_rule_controller.dart';

class HomeBinding extends Bindings
    with ClientModule, DatasourceModule, RepositoryModule, ConfigModule {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController());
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
            GetCustomerByCustomerIdUseCase(repository: customerRepository)));
    Get.lazyPut(
      () => AddFormController(
        getCompanyFormUseCase: GetCompanyFormUseCase(
          repository: companyFormRepository,
        ),
        getIndustryUseCase: GetIndustryUseCase(
          repository: companyFormRepository,
        ),
      ),
    );
    Get.lazyPut(
      () => ManageRulesController(
        customersUseCase: GetCustomersUseCase(repository: customersRepository),
        sitesUseCase: GetSitesUseCase(repository: customersRepository),
        jobTypeUseCase: GetJobTypeUseCase(repository: customersRepository),
        tradeUseCase: GetJobTradeUseCase(repository: customersRepository),
        assetsClassUseCase:
            GetAssetsClassUseCase(repository: customersRepository),
        formRulesUseCase: GetFormRulesUseCase(repository: customersRepository),
        deleteFormRuleUseCase:
            DeleteFormRuleUseCase(repository: customersRepository),
      ),
    );
  }
}
