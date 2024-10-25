import 'package:smart_form_deployment/data/datasource/customer/customers_datasource.dart';
import 'package:smart_form_deployment/data/datasource/customer/customers_datasource_impl.dart';
import 'package:smart_form_deployment/data/datasource/rule/rule_datasource_impl.dart';
import 'package:smart_form_deployment/data/datasource/user_detail/user_detail_datasource.dart';
import 'package:smart_form_deployment/data/datasource/user_detail/user_detail_datasource_impl.dart';
import '../data/datasource/form/company_form_datasource.dart';
import '../data/datasource/form/company_form_datasource_impl.dart';
import '../data/datasource/rule/rule_datasource.dart';
import 'client_module.dart';

mixin DatasourceModule on ClientModule {
  UserDetailDataSource get userDetailDataSource {
    return UserDetailDataSourceImpl(apiClient: apiClient);
  }

  CustomersDatasource get customersDatasource {
    return CustomersDatasourceImpl(apiClientIgnoreToken: apiClientIgnoreToken);
  }

  CompanyFormDatasource get companyDataSource {
    return CompanyFormDatasourceImpl(apiClient: apiClient);
  }

  RuleDatasource get ruleDataSource {
    return RuleDatasourceImpl(apiClient: apiClient);
  }
}
