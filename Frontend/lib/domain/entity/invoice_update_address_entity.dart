import 'invoice_update_version_entity.dart';

class InvoiceUpdateAddressEntity {
  final String uniqueId;
  final int autoId;
  final String tenantId;
  final String invoiceNumber;
  final int userId;
  final String customerId;
  final String customerName;
  final String? customerOrderNumber;
  final String customerAddress1;
  final String customerAddress2;
  final String customerAddress3;
  final String customerAddress4;
  final String customerPostcode;
  final String siteId;
  final String siteName;
  final String siteAddress1;
  final String siteAddress2;
  final String siteAddress3;
  final String siteAddress4;
  final String sitePostcode;
  final String invoiceTo;
  final String accountNumber;
  final String deliveryLocation;
  final String description;
  final String dateRaised;
  final String raisedBy;
  final DateTime? dateDue;
  final String invoiceHeader;
  final String terms;
  final String notes;
  final double totalExcludeVAT;
  final double subtotal;
  final double discountAmount;
  final double vatAmount;
  final String addressName;
  final String address1;
  final String address2;
  final String address3;
  final String address4;
  final String postcode;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool deleted;
  final InvoiceUpdateVersionEntity version;

  InvoiceUpdateAddressEntity({
    required this.uniqueId,
    required this.autoId,
    required this.tenantId,
    required this.invoiceNumber,
    required this.userId,
    required this.customerId,
    required this.customerName,
    required this.customerOrderNumber,
    required this.customerAddress1,
    required this.customerAddress2,
    required this.customerAddress3,
    required this.customerAddress4,
    required this.customerPostcode,
    required this.siteId,
    required this.siteName,
    required this.siteAddress1,
    required this.siteAddress2,
    required this.siteAddress3,
    required this.siteAddress4,
    required this.sitePostcode,
    required this.invoiceTo,
    required this.accountNumber,
    required this.deliveryLocation,
    required this.description,
    required this.dateRaised,
    required this.raisedBy,
    required this.dateDue,
    required this.invoiceHeader,
    required this.terms,
    required this.notes,
    required this.totalExcludeVAT,
    required this.subtotal,
    required this.discountAmount,
    required this.vatAmount,
    required this.addressName,
    required this.address1,
    required this.address2,
    required this.address3,
    required this.address4,
    required this.postcode,
    required this.createdAt,
    required this.updatedAt,
    required this.deleted,
    required this.version,
  });
}
