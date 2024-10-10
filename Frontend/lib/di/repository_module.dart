import 'package:direct_sale/data/repository/invoice_repository_impl.dart';
import 'package:direct_sale/domain/repositories/address_repository.dart';
import '../data/repository/address_repository_impl.dart';
import '../domain/repositories/invoice_repository.dart';
import '../data/repository/part_library_repository_impl.dart';
import '../domain/repositories/part_library_repository.dart';
import 'datasource_module.dart';
import 'package:direct_sale/data/repository/customer_repository_imp.dart';
import 'package:direct_sale/data/repository/part_repository_impl.dart';
import 'package:direct_sale/data/repository/site_repository_imp.dart';
import 'package:direct_sale/data/repository/system_settings_repository_impl.dart';
import 'package:direct_sale/data/repository/tax_rate_repository_impl.dart';
import 'package:direct_sale/data/repository/user_detail_repository_impl.dart';
import 'package:direct_sale/domain/repositories/customer_repository.dart';
import 'package:direct_sale/domain/repositories/part_repository.dart';
import 'package:direct_sale/domain/repositories/site_repository.dart';
import 'package:direct_sale/domain/repositories/system_settings_repository.dart';
import 'package:direct_sale/domain/repositories/tax_rate_repository.dart';
import 'package:direct_sale/domain/repositories/user_detail_repository.dart';

mixin RepositoryModule on DatasourceModule {
  CustomerRepository get customerRepository {
    return CustomerRepositoryImpl(dataSource: customerDataSource);
  }

  SiteRepository get siteRepository {
    return SiteRepositoryImpl(dataSource: siteDataSource);
  }

  PartRepository get partRepository {
    return PartRepositoryImpl(dataSource: partDataSource);
  }

  LibraryRepository get libraryRepository {
    return LibraryRepositoryImpl(dataSource: libraryDataSource);
  }

  SystemSettingsRepository get systemSettingRepository {
    return SystemSettingsRepositoryImpl(dataSource: systemSettingDataSource);
  }

  TaxRateRepository get taxRateRepository {
    return TaxRateRepositoryImpl(dataSource: taxRateDataSource);
  }

  InvoiceRepository get invoiceRepository {
    return InvoiceRepositoryImpl(dataSource: invoiceDataSource);
  }

  UserDetailRepository get userDetailRepository {
    return UserDetailRepositoryImpl(userDetailDataSource: userDetailDataSource);
  }

  AddressRepository get addressRepository {
    return AddressRepositoryImpl(dataSource: addressDatasource);
  }
}
