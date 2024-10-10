import 'package:direct_sale/data/api/request/invoice_detail_request.dart';
import 'package:direct_sale/data/api/request/update_nominal_code_request.dart';

import '../../data/api/request/invoice_update_address_request.dart';
import '../../data/api/request/invoice_update_request.dart';
import '../entity/invoice_data_entity.dart';
import '../entity/invoice_detail_entity.dart';
import 'package:direct_sale/data/api/request/create_invoice_request.dart';
import 'package:direct_sale/data/api/request/find_all_invoices_request.dart';
import 'package:direct_sale/domain/entity/all_invoice_entity.dart';

import '../entity/invoice_entity.dart';
import '../entity/invoice_update_address_entity.dart';
import '../entity/nominal_code_entity.dart';
import '../entity/nominal_code_update_entity.dart';

abstract class InvoiceRepository {

  Future<InvoiceEntity?> downloadInvoice(String invoiceId);

  Future<InvoiceEntity> printInvoice(String invoiceId);

  Future<InvoiceEntity> exportCSV(FindAllInvoicesRequest request,);

  Future<InvoiceDetailEntity> getInvoiceDetailResponse(
    InvoiceDetailRequest request,
  );

  Future<InvoiceUpdateAddressEntity?> invoiceUpdateAddress(
    InvoiceUpdateAddressRequest request,
  );

  Future<List<NominalCodeEntity>?> getNominalCode();

  Future<InvoiceUpdateAddressEntity?> invoiceUpdate(
      InvoiceUpdateRequest request,
  );

  Future<NominalCodeUpdateEntity?> updateNominalCode(
      UpdateNominalCodeRequest updateNominalCodeRequest,
      String invoiceLineId,
  );


  Future<AllInvoicePagingEntity> findAllInvoices(
    FindAllInvoicesRequest request,
  );

  Future<InvoiceDataEntity?> createInvoice(
      CreateInvoiceRequest createInvoiceRequest);

  Future<bool> deleteInvoice(String invoiceId);

  Future<bool> sendEmailInvoice(Map<String, dynamic> request);
}
