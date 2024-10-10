import '../../api/request/invoice_detail_request.dart';
import '../../api/request/invoice_update_address_request.dart';
import '../../api/request/invoice_update_request.dart';
import '../../api/request/update_nominal_code_request.dart';
import '../../api/response/delete_invoice_response.dart';
import '../../api/response/invoice_data_response.dart';
import '../../api/response/invoice_detail_response.dart';

import 'package:direct_sale/data/api/request/create_invoice_request.dart';
import 'package:direct_sale/data/api/request/find_all_invoices_request.dart';
import 'package:direct_sale/data/api/response/find_all_invoices_response.dart';
import 'package:direct_sale/data/api/response/base_response.dart';

import '../../api/response/invoice_response.dart';
import '../../api/response/invoice_update_address_response.dart';
import '../../api/response/nominal_code_response.dart';
import '../../api/response/nominal_code_update_response.dart';

abstract class InvoiceDatasource {
  Future<InvoiceResponse?> downloadInvoice(String invoiceId);

  Future<InvoiceResponse?> printInvoice(String invoiceId);

  Future<InvoiceResponse?> exportCSV(
    FindAllInvoicesRequest request,
  );

  Future<InvoiceDataResponse?> createInvoice(CreateInvoiceRequest request);

  Future<InvoiceDetailResponse?> getInvoiceDetailResponse(
    InvoiceDetailRequest request,
  );

  Future<InvoiceUpdateAddressResponse?> invoiceUpdateAddress(
    InvoiceUpdateAddressRequest request,
  );

  Future<InvoiceUpdateAddressResponse?> invoiceUpdate(
    InvoiceUpdateRequest request,
  );

  Future<NominalCodeUpdateResponse?> updateNominalCode(
    UpdateNominalCodeRequest request,
    String invoiceLineId,
  );

  Future<List<NominalCodeResponse>?> getNominalCode();

  Future<BasePagingResponse<FindAllInvoicesResponse>?> findAllInvoices(
    FindAllInvoicesRequest request,
  );

  Future<DeleteInvoiceResponse?> deleteInvoice(
    String invoiceId,
  );

  Future<bool?> sendEmailInvoice(
    Map<String, dynamic> request,
  );
}
