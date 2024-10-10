import 'package:direct_sale/data/api/response/find_all_invoices_response.dart';
import 'package:direct_sale/data/api/response/invoice_lines.dart';
import 'package:direct_sale/domain/entity/all_invoice_entity.dart';
import 'package:direct_sale/domain/entity/invoice_lines_entity.dart';

class InvoiceMapper {
  static InvoiceLinesEntity toInvoiceLinesEntity({
    required InvoiceLines response,
  }) {
    return InvoiceLinesEntity(
      invoiceLineId: response.invoiceLineId,
      id: response.id,
      tenantId: response.tenantId,
      userId: response.userId,
      description: response.description,
      qty: response.qty,
      costPerUnit: response.costPerUnit,
      sellPerUnit: response.sellPerUnit,
      discountAmount: response.discountAmount,
      vatRate: response.vatRate,
      total: response.total,
      invoiceId: response.invoiceId,
      deleted: response.deleted,
      taxCodeId: response.taxCodeId,
      taxCodeDescription: response.taxCodeDescription,
      nominalCodeId: response.nominalCodeId,
      nominalCode: response.nominalCode,
      nominalCodeDescription: response.nominalCodeDescription,
    );
  }

  static AllInvoiceEntity toAllInvoiceEntity({
    required FindAllInvoicesResponse response,
  }) {
    final invoiceLines = List<InvoiceLines>.from(response.lines ?? []).map((e) {
      return InvoiceMapper.toInvoiceLinesEntity(response: e);
    }).toList();
    return AllInvoiceEntity(
      invoiceId: response.invoiceId,
      tenantId: response.tenantId,
      userId: response.userId,
      invoiceNumber: response.invoiceNumber,
      customerId: response.customerId,
      customerName: response.customerName,
      customerOrderNumber: response.customerOrderNumber,
      siteId: response.siteId,
      siteName: response.siteName,
      invoiceTo: response.invoiceTo,
      accountNumber: response.accountNumber,
      deliveryLocation: response.deliveryLocation,
      description: response.description,
      dateRaised: response.dateRaised,
      raisedBy: response.raisedBy,
      invoiceHeader: response.invoiceHeader,
      terms: response.terms,
      notes: response.notes,
      totalExcludeVAT: response.totalExcludeVAT,
      subtotal: response.subtotal,
      discountAmount: response.discountAmount,
      vatAmount: response.vatAmount,
      addressName: response.addressName,
      address1: response.address1,
      address2: response.address2,
      address3: response.address3,
      address4: response.address4,
      postcode: response.postcode,
      customerAddress1: response.customerAddress1,
      customerAddress2: response.customerAddress2,
      customerAddress3: response.customerAddress3,
      customerAddress4: response.customerAddress4,
      customerPostcode: response.customerPostcode,
      siteAddress1: response.siteAddress1,
      siteAddress2: response.siteAddress2,
      siteAddress3: response.siteAddress3,
      siteAddress4: response.siteAddress4,
      sitePostcode: response.sitePostcode,
      lines: invoiceLines,
      customerAddress: response.customerAddress,
      siteAddress: response.siteAddress,
      invoiceAddress: response.invoiceAddress,
    );
  }
}
