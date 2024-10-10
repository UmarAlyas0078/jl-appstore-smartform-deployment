import 'package:direct_sale/data/datasource/address/address_datasource.dart';
import 'package:direct_sale/data/datasource/invoice/invoice_datasource.dart';
import 'package:direct_sale/data/datasource/invoice/invoice_datasource_impl.dart';
import 'package:direct_sale/data/datasource/customers/customers_datasource.dart';
import 'package:direct_sale/data/datasource/customers/customers_datasource_impl.dart';
import 'package:direct_sale/data/datasource/library/part_library_datasource.dart';
import 'package:direct_sale/data/datasource/library/part_library_datasource_impl.dart';
import 'package:direct_sale/data/datasource/part/part_datasource.dart';
import 'package:direct_sale/data/datasource/part/part_datasource_impl.dart';
import 'package:direct_sale/data/datasource/site/site_datasource.dart';
import 'package:direct_sale/data/datasource/site/site_datasource_impl.dart';
import 'package:direct_sale/data/datasource/system_settings/system_settings_datasource.dart';
import 'package:direct_sale/data/datasource/system_settings/system_settings_datasource_impl.dart';
import 'package:direct_sale/data/datasource/tax_rate/tax_rate_datasource.dart';
import 'package:direct_sale/data/datasource/tax_rate/tax_rate_datasource_impl.dart';
import 'package:direct_sale/data/datasource/user_detail/user_detail_datasource.dart';
import 'package:direct_sale/data/datasource/user_detail/user_detail_datasource_impl.dart';
import '../data/datasource/address/address_datasource_impl.dart';
import 'client_module.dart';

mixin DatasourceModule on ClientModule {
  CustomersDatasource get customerDataSource {
    return CustomersDataSourceImpl(apiClient: apiClient);
  }

  SiteDataSource get siteDataSource {
    return SiteDataSourceImpl(apiClient: apiClient);
  }

  PartLibraryDataSource get libraryDataSource {
    return PartLibraryDataSourceImpl(apiClient: apiClient);
  }

  PartDataSource get partDataSource {
    return PartDataSourceImpl(apiClient: apiClient);
  }

  TaxRateDataSource get taxRateDataSource {
    return TaxRateDataSourceImpl(apiClient: apiClient);
  }

  SystemSettingsDataSource get systemSettingDataSource {
    return SystemSettingsDataSourceImpl(apiClient: apiClient);
  }

  /// invoice datasource
  InvoiceDatasource get invoiceDataSource {
    return InvoiceDataSourceImp(apiClient: apiClient);
  }

  UserDetailDataSource get userDetailDataSource {
    return UserDetailDataSourceImpl(apiClient: apiClient);
  }

  AddressDatasource get addressDatasource {
    return AddressDatasourceImpl();
  }
}
