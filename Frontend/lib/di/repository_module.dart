import 'datasource_module.dart';
import 'package:direct_sale/data/repository/user_detail_repository_impl.dart';
import 'package:direct_sale/domain/repositories/user_detail_repository.dart';

mixin RepositoryModule on DatasourceModule {
  UserDetailRepository get userDetailRepository {
    return UserDetailRepositoryImpl(userDetailDataSource: userDetailDataSource);
  }
}
