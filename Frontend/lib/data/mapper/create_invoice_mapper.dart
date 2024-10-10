import 'package:direct_sale/data/api/response/invoice_data_response.dart';
import 'package:direct_sale/domain/entity/invoice_data_entity.dart';

class CreateInvoiceMapper {
  static InvoiceDataEntity fromCreateInvoiceDataResponse({
    required InvoiceDataResponse response,
  }) {
    return InvoiceDataEntity(
        accountNumber: response.accountNumber,
        address1: response.address1,
        address2: response.address2,
        address3: response.address3,
        address4: response.address4,
        addressName: response.addressName,
        customerId: response.customerId,
        customerName: response.customerName,
        customerAddress1: response.customerAddress1,
        customerAddress2: response.customerAddress2,
        customerAddress3: response.customerAddress3,
        customerAddress4: response.customerAddress4,
        customerPostcode: response.customerPostcode,
        dateRaised: response.dateRaised,
        deliveryLocation: response.deliveryLocation,
        description: response.description,
        discountAmount: response.discountAmount,
        invoiceHeader: response.invoiceHeader,
        invoiceTo: response.invoiceTo,
        notes: response.notes,
        raisedBy: response.raisedBy,
        siteId: response.siteId,
        siteName: response.siteName,
        siteAddress1: response.siteAddress1,
        siteAddress2: response.siteAddress2,
        siteAddress3: response.siteAddress3,
        siteAddress4: response.siteAddress4,
        sitePostcode: response.sitePostcode,
        subtotal: response.subtotal,
        terms: response.terms,
        totalExcludeVAT: response.totalExcludeVAT,
        vatAmount: response.vatAmount,
        uniqueId: response.uniqueId,
        tenantId: response.tenantId,
        userId: response.userId,
        postcode: response.postcode,
        createdAt: response.createdAt,
        updatedAt: response.updatedAt,
        deleted: response.deleted,
        version: response.version,
        invoiceNumber: response.invoiceNumber,
        autoId: response.autoId);
  }
}
