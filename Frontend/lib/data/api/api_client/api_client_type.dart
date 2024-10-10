import 'package:dio/dio.dart';
import 'package:direct_sale/data/api/request/create_site_request.dart';
import 'package:direct_sale/data/api/response/base_response.dart';
import 'package:direct_sale/data/api/response/find_all_invoices_response.dart';
import 'package:direct_sale/data/api/response/invoice_detail_response.dart';
import 'package:direct_sale/data/api/response/nominal_code_response.dart';
import 'package:direct_sale/data/api/response/seach_part_library_response.dart';
import 'package:direct_sale/data/api/response/search_customer_response.dart';
import 'package:direct_sale/data/api/response/search_part_response.dart';
import 'package:direct_sale/data/api/response/search_site_response.dart';
import 'package:direct_sale/data/api/response/search_tax_rate_response.dart';
import 'package:direct_sale/data/api/response/user_detail_response.dart';
import 'package:retrofit/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import 'package:retrofit/retrofit.dart' as retrofit;

import '../request/create_invoice_request.dart';
import '../request/invoice_update_address_request.dart';
import '../request/invoice_update_request.dart';
import '../request/send_email_request.dart';
import '../request/update_nominal_code_request.dart';
import '../response/create_customer_response.dart';
import '../response/create_site_response.dart';
import '../response/customer_tags_response.dart';
import '../response/customer_type_response.dart';
import '../response/delete_invoice_response.dart';
import '../response/invoice_data_response.dart';
import '../response/invoice_update_address_response.dart';
import '../response/nominal_code_update_response.dart';

part 'api_client_type.g.dart';

@retrofit.RestApi()
abstract class APIClientType {
  factory APIClientType(Dio dio, {String baseUrl}) = _APIClientType;

  @retrofit.GET('/invoice/findOne/{invoiceId}')
  Future<BaseResponse<InvoiceDetailResponse>> getInvoiceDetailResponse(
    @retrofit.Path('invoiceId') String invoiceId,
  );

  @retrofit.PUT('/invoice/updateAddress/{invoiceId}')
  Future<BaseResponse<InvoiceUpdateAddressResponse>> invoiceUpdateAddress(
    @retrofit.Path('invoiceId') String invoiceId,
    @retrofit.Body() InvoiceUpdateAddressRequest request,
  );

  @retrofit.PUT('/invoice/update/{invoiceId}')
  Future<BaseResponse<InvoiceUpdateAddressResponse>> invoiceAddress(
    @retrofit.Path('invoiceId') String invoiceId,
    @retrofit.Body() InvoiceUpdateRequest request,
  );

  @retrofit.PUT('/invoice-line/updateNominal/{invoiceId}')
  Future<BaseResponse<NominalCodeUpdateResponse>> updateNominalCode(
    @retrofit.Path('invoiceId') String invoiceId,
    @retrofit.Body() UpdateNominalCodeRequest request,
  );

  @retrofit.GET('/nominal-code')
  Future<BaseListResponse<NominalCodeResponse>> getNominalCode();

  @GET('/invoice/download/{invoiceId}')
  @DioResponseType(ResponseType.bytes)
  Future<HttpResponse<List<int>>> downloadInvoice(
    @retrofit.Path('invoiceId') String invoiceId,
  );

  @GET('/invoice/print/{invoiceId}')
  @DioResponseType(ResponseType.bytes)
  Future<HttpResponse<List<int>>> printInvoice(
    @retrofit.Path('invoiceId') String invoiceId,
  );

  @GET('/invoice/exportCSV')
  @DioResponseType(ResponseType.bytes)
  Future<HttpResponse<List<int>>> exportCSV(
    @retrofit.Queries() Map<String, dynamic> queries,
  );

  @retrofit.POST('/invoice/create')
  Future<BaseResponse<InvoiceDataResponse>> createInvoice(
    @retrofit.Body() CreateInvoiceRequest request,
  );

  @retrofit.GET('/customer')
  Future<BaseListResponse<SearchCustomerResponse>> getCustomers(
    @retrofit.Query('SearchFilter') String searchTerm,
  );

  @retrofit.GET('/site')
  Future<BaseListResponse<SearchSiteResponse>> getSites(
    @retrofit.Query('CustomerId') String customerId,
    @retrofit.Query('SearchFilter') String searchFilter,
  );

  @retrofit.GET('/part-libary')
  Future<BaseListResponse<SearchPartLibraryResponse>> getPartsLibrary();

  @retrofit.GET('/part')
  Future<BaseListResponse<SearchPartResponse>> getParts(
      @retrofit.Query('PartLibraryId') String partLibraryId);

  @retrofit.GET('/tax-code')
  Future<BaseListResponse<SearchTaxRateResponse>> getTaxRates();

  @retrofit.GET('/user')
  Future<BaseResponse<UserDetailResponse>> getUserDetail(
    @retrofit.Query('email') String email,
  );

  @retrofit.GET('/invoice/findAll')
  Future<BasePagingResponse<FindAllInvoicesResponse>> findAllInvoices(
    @retrofit.Queries() Map<String, dynamic> queries,
  );

  @retrofit.DELETE('/invoice/delete/{invoiceId}')
  Future<DeleteInvoiceResponse> deleteInvoice(
    @retrofit.Path('invoiceId') String invoiceId,
  );

  @retrofit.POST('/invoice/sendEmail/{invoiceId}')
  Future<BaseResponse<String?>> sendEmailInvoice(
    @retrofit.Path('invoiceId') String invoiceId,
    @retrofit.Body() SendEmailRequest request,
  );

  @retrofit.GET('/customer/types')
  Future<BaseListResponse<CustomerTypeResponse>> getCustomerTypes();

  @retrofit.GET('/customer/selling-rates')
  Future<BaseListResponse<CustomerTypeResponse>> getSellingRates();

  @retrofit.GET('/customer/account-managers')
  Future<BaseListResponse<CustomerTypeResponse>> getAccountManagers();

  @retrofit.GET('/site/areas')
  Future<BaseListResponse<CustomerTypeResponse>> getAreas();

  @retrofit.GET('/customer/tags')
  Future<BaseListResponse<CustomerTagsResponse>> getCustomerTags();

  @retrofit.GET('/site/tags')
  Future<BaseListResponse<CustomerTagsResponse>> getSiteTags();

  @retrofit.POST('/site/create')
  Future<BaseResponse<CreateSiteResponse>> createSite(
    @retrofit.Body() CreateSiteRequest request,
  );

  @retrofit.POST('/customer/create')
  Future<BaseResponse<CreateCustomerResponse>> createCustomer(
   @retrofit.Body() CreateSiteRequest request,
  );
}
