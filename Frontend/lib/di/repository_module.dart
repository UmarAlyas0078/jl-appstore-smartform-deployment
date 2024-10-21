import 'package:smart_form_deployment/domain/repositories/company_form_repository.dart';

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
}
