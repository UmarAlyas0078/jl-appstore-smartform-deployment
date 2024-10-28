import 'package:smart_form_deployment/data/repository/customers_repository_impl.dart';
import 'package:smart_form_deployment/domain/repositories/customers_repository.dart';

import 'package:smart_form_deployment/data/repository/asset_class_repository_impl.dart';
import 'package:smart_form_deployment/data/repository/customer_repository_impl.dart';
import 'package:smart_form_deployment/data/repository/job_types_repository_impl.dart';
import 'package:smart_form_deployment/data/repository/rule_repository_impl.dart';
import 'package:smart_form_deployment/data/repository/site_repository_impl.dart';
import 'package:smart_form_deployment/data/repository/trade_repository_impl.dart';
import 'package:smart_form_deployment/domain/repositories/asset_class_repository.dart';
import 'package:smart_form_deployment/domain/repositories/company_form_repository.dart';
import 'package:smart_form_deployment/domain/repositories/customer_repository.dart';
import 'package:smart_form_deployment/domain/repositories/job_types_repository.dart';
import 'package:smart_form_deployment/domain/repositories/rule_repository.dart';
import 'package:smart_form_deployment/domain/repositories/site_repository.dart';
import 'package:smart_form_deployment/domain/repositories/trade_repository.dart';

import '../data/repository/company_form_repository_impl.dart';
import 'datasource_module.dart';
import 'package:smart_form_deployment/data/repository/user_detail_repository_impl.dart';
import 'package:smart_form_deployment/domain/repositories/user_detail_repository.dart';

mixin RepositoryModule on DatasourceModule {
  UserDetailRepository get userDetailRepository {
    return UserDetailRepositoryImpl(userDetailDataSource: userDetailDataSource);
  }

  CompanyFormRepository get companyFormRepository {
    return CompanyFormRepositoryImpl(dataSource: companyDataSource);
  }

  TradeRepository get tradeRepository {
    return TradeRepositoryImpl(ruleDatasource: ruleDataSource);
  }

  JobTypesRepository get jobTypeRepository {
    return JobTypesRepositoryImpl(ruleDatasource: ruleDataSource);
  }

  AssetClassRepository get assetClassRepository {
    return AssetClassRepositoryImpl(ruleDatasource: ruleDataSource);
  }

  CustomerRepository get customerRepository {
    return CustomerRepositoryImpl(ruleDatasource: ruleDataSource);
  }

  SiteRepository get siteRepository {
    return SiteRepositoryImpl(ruleDatasource: ruleDataSource);
  }

  RuleRepository get ruleRepository {
    return RuleRepositoryImpl(datasource: ruleDataSource);
  }

  CustomersRepository get customersRepository {
    return CustomersRepositoryImpl(customersDatasource: customersDatasource);
  }
}
