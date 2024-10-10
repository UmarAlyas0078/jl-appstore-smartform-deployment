import 'package:direct_sale/di/client_module.dart';
import 'package:direct_sale/di/config_module.dart';
import 'package:direct_sale/di/datasource_module.dart';
import 'package:direct_sale/di/repository_module.dart';
import 'package:direct_sale/domain/usecase/create_customer_use_case.dart';
import 'package:direct_sale/domain/usecase/create_invoice_use_case.dart';
import 'package:direct_sale/domain/usecase/fetch_customers_use_case.dart';
import 'package:direct_sale/domain/usecase/fetch_part_library_use_case.dart';
import 'package:direct_sale/domain/usecase/fetch_parts_use_case.dart';
import 'package:direct_sale/domain/usecase/fetch_sites_use_case.dart';
import 'package:direct_sale/domain/usecase/fetch_tax_rate_use_case.dart';
import 'package:direct_sale/domain/usecase/find_all_invoice_use_case.dart';
import 'package:direct_sale/domain/usecase/get_user_detail_use_case.dart';
import 'package:direct_sale/domain/usecase/send_email_invoice_use_case.dart';
import 'package:direct_sale/presentation/home/add_direct_sale/controllers/add_direct_sale_controller.dart';
import 'package:direct_sale/presentation/home/all_sale/all_sale_controller.dart';
import 'package:direct_sale/presentation/home/main/home_controller.dart';
import 'package:direct_sale/presentation/invoice_detail/invoice_detail_controller.dart';
import 'package:get/get.dart';

import '../../../domain/usecase/account_manager_use_case.dart';
import '../../../domain/usecase/create_site_use_case.dart';
import '../../../domain/usecase/customer_tags_use_case.dart';
import '../../../domain/usecase/customer_types_use_case.dart';
import '../../../domain/usecase/address/get_place_detail_use_case.dart';
import '../../../domain/usecase/address/make_address_suggestion_use_case.dart';
import '../../../domain/usecase/delete_invoice_use_case.dart';
import '../../../domain/usecase/export_invoice_cvs_use_case.dart';
import '../../../domain/usecase/invoice_use_case/invocie_detail_use_case.dart';
import '../../../domain/usecase/invoice_use_case/invoice_update_address_use_case.dart';
import '../../../domain/usecase/invoice_use_case/invoice_update_use_case.dart';
import '../../../domain/usecase/invoice_use_case/nominal_code_use_case.dart';
import '../../../domain/usecase/invoice_use_case/update_nominal_code_use_case.dart';
import '../../../domain/usecase/print_invoice_use_case.dart';
import '../../../domain/usecase/selling_rates_use_case.dart';
import '../../../domain/usecase/site_areas_use_case.dart';
import '../../../domain/usecase/site_tags_use_case.dart';

class HomeBinding extends Bindings
    with ClientModule, DatasourceModule, RepositoryModule, ConfigModule {
  @override
  void dependencies() {
    Get.lazyPut(
      () => InvoiceDetailController(
        invoiceDetailUseCase: InvoiceDetailUseCase(
          invoiceRepository: invoiceRepository,
        ),
        invoiceUpdateAddressUseCase: InvoiceUpdateAddressUseCase(
          invoiceRepository: invoiceRepository,
        ),
        invoiceUpdateUseCase: InvoiceUpdateUseCase(
          invoiceRepository: invoiceRepository,
        ),
        nominalCodeUseCase: NominalCodeUseCase(
          invoiceRepository: invoiceRepository,
        ),
        updateNominalCodeUseCase: UpdateNominalCodeUseCase(
          invoiceRepository: invoiceRepository,
        ),
        printInvoiceUseCase: PrintInvoiceUseCase(
          repository: invoiceRepository,
        ),
        sendEmailInvoiceUseCase: SendEmailInvoiceUseCase(
          repository: invoiceRepository,
        ),
      ),
    );
    Get.lazyPut(
      () => HomeController(
          getUserDetailUseCase: GetUserDetailUseCase(repository: userDetailRepository)),
    );
    Get.lazyPut(
      () => AllSaleController(
        findAllInvoiceUseCase: FindAllInvoiceUseCase(repository: invoiceRepository),
        printInvoiceUseCase: PrintInvoiceUseCase(
          repository: invoiceRepository,
        ),
        exportInvoiceCsvUseCase: ExportInvoiceCsvUseCase(
          repository: invoiceRepository,
        ),
        deleteInvoiceUseCase: DeleteInvoiceUseCase(repository: invoiceRepository),
        sendEmailInvoiceUseCase: SendEmailInvoiceUseCase(
          repository: invoiceRepository,
        ),
      ),
    );
    Get.lazyPut(
      () => AddDirectSaleController(
        fetchCustomersUseCase: FetchCustomersUseCase(repository: customerRepository),
        fetchSitesUseCase: FetchSitesUseCase(repository: siteRepository),
        fetchPartLibraryUseCase: FetchPartLibraryUseCase(repository: libraryRepository),
        fetchPartsUseCase: FetchPartsUseCase(repository: partRepository),
        fetchTaxRateUseCase: FetchTaxRateUseCase(repository: taxRateRepository),
        createInvoiceUseCase: CreateInvoiceUseCase(repository: invoiceRepository),
        getNominalCodeUseCase: NominalCodeUseCase(invoiceRepository: invoiceRepository),
        makeAddressSuggestionUseCase: MakeAddressSuggestionUseCase(
          repository: addressRepository,
        ),
        getPlaceDetailUseCase: GetPlaceDetailUseCase(
          repository: addressRepository,
        ),
        customerTypesUseCase: CustomerTypesUseCase(
          customerRepository: customerRepository,
        ),
        sellingRatesUseCase: SellingRatesUseCase(
          customerRepository: customerRepository,
        ),
        accountManagerUseCase: AccountManagerUseCase(
          customerRepository: customerRepository,
        ),
        siteAreasUseCase: SiteAreasUseCase(
          customerRepository: customerRepository,
        ),
        customerTagsUseCase: CustomerTagsUseCase(
          customerRepository: customerRepository,
        ),
        createSiteUseCase: CreateSiteUseCase(
          customerRepository: customerRepository,
        ),
        createCustomerUseCase: CreateCustomerUseCase(
          customerRepository: customerRepository,
        ),
        siteTagsUseCase: SiteTagsUseCase(
          customerRepository: customerRepository,
        ),
      ),
    );
  }
}
