import 'package:smart_form_deployment/data/repository/customers_repository_impl.dart';
import 'package:smart_form_deployment/domain/repositories/customers_repository.dart';

import 'datasource_module.dart';
import 'package:smart_form_deployment/data/repository/user_detail_repository_impl.dart';
import 'package:smart_form_deployment/domain/repositories/user_detail_repository.dart';

mixin RepositoryModule on DatasourceModule {
  UserDetailRepository get userDetailRepository {
    return UserDetailRepositoryImpl(userDetailDataSource: userDetailDataSource);
  }

  CustomersRepository get customersRepository {
    return CustomersRepositoryImpl(customersDatasource: customersDatasource);
  }
}
