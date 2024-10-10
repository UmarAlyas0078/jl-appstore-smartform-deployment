class InvoiceDataEntity {
  final String accountNumber;
  final String address1;
  final String address2;
  final String address3;
  final String address4;
  final String addressName;
  final String customerId;
  final String customerName;
  final String customerAddress1;
  final String customerAddress2;
  final String customerAddress3;
  final String customerAddress4;
  final String customerPostcode;
  final DateTime dateRaised;
  final String deliveryLocation;
  final String description;
  final double discountAmount;
  final String invoiceHeader;
  final String invoiceTo;
  final String notes;
  final String raisedBy;
  final String siteId;
  final String siteName;
  final String siteAddress1;
  final String siteAddress2;
  final String siteAddress3;
  final String siteAddress4;
  final String sitePostcode;
  final double subtotal;
  final String terms;
  final double totalExcludeVAT;
  final double vatAmount;
  final String uniqueId;
  final String tenantId;
  final String userId;
  final String postcode;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool deleted;
  final int? version;
  final String? invoiceNumber;
  final int autoId;

  InvoiceDataEntity( {
    required this.accountNumber,
    required this.address1,
    required this.address2,
    required this.address3,
    required this.address4,
    required this.addressName,
    required this.customerId,
    required this.customerName,
    required this.customerAddress1,
    required this.customerAddress2,
    required this.customerAddress3,
    required this.customerAddress4,
    required this.customerPostcode,
    required this.dateRaised,
    required this.deliveryLocation,
    required this.description,
    required this.discountAmount,
    required this.invoiceHeader,
    required this.invoiceTo,
    required this.notes,
    required this.raisedBy,
    required this.siteId,
    required this.siteName,
    required this.siteAddress1,
    required this.siteAddress2,
    required this.siteAddress3,
    required this.siteAddress4,
    required this.sitePostcode,
    required this.subtotal,
    required this.terms,
    required this.totalExcludeVAT,
    required this.vatAmount,
    required this.uniqueId,
    required this.tenantId,
    required this.userId,
    required this.postcode,
    required this.createdAt,
    required this.updatedAt,
    required this.deleted,
    this.invoiceNumber,
    this.version,
    required this.autoId,
  });
}
