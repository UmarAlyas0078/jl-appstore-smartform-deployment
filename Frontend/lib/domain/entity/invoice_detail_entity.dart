import 'invoice_line_entity.dart';

class InvoiceDetailEntity {
  final String? invoiceId;
  final String? tenantId;
  final int? userId;
  final String? invoiceNumber;
  final String? customerId;
  final String? customerName;
  final String? customerOrderNumber;
  final String? siteId;
  final String? siteName;
  final String? invoiceTo;
  final String? accountNumber;
  final String? deliveryLocation;
  final String? description;
  final String? dateRaised;
  final String? raisedBy;
  final String? invoiceHeader;
  final String? terms;
  final String? notes;
  final double? totalExcludeVAT;
  final double? subtotal;
  final double? discountAmount;
  final double? vatAmount;
  final String? addressName;
  final String? address1;
  final String? address2;
  final String? address3;
  final String? address4;
  final String? postcode;
  final String? customerAddress1;
  final String? customerAddress2;
  final String? customerAddress3;
  final String? customerAddress4;
  final String? customerPostcode;
  final String? siteAddress1;
  final String? siteAddress2;
  final String? siteAddress3;
  final String? siteAddress4;
  final String? sitePostcode;
  final String? customerAddress;
  final String? siteAddress;
  final String? invoiceAddress;
  final List<InvoiceLineEntity>? invoiceLines;

  InvoiceDetailEntity({
    this.invoiceId,
    this.tenantId,
    this.userId,
    this.invoiceNumber,
    this.customerId,
    this.customerName,
    this.customerOrderNumber,
    this.siteId,
    this.siteName,
    this.invoiceTo,
    this.accountNumber,
    this.deliveryLocation,
    this.description,
    this.dateRaised,
    this.raisedBy,
    this.invoiceHeader,
    this.terms,
    this.notes,
    this.totalExcludeVAT,
    this.subtotal,
    this.discountAmount,
    this.vatAmount,
    this.addressName,
    this.address1,
    this.address2,
    this.address3,
    this.address4,
    this.postcode,
    this.customerAddress1,
    this.customerAddress2,
    this.customerAddress3,
    this.customerAddress4,
    this.customerPostcode,
    this.siteAddress1,
    this.siteAddress2,
    this.siteAddress3,
    this.siteAddress4,
    this.sitePostcode,
    this.customerAddress,
    this.siteAddress,
    this.invoiceAddress,
    this.invoiceLines,
  });

  InvoiceDetailEntity copyWith({
    String? invoiceId,
    String? tenantId,
    int? userId,
    String? invoiceNumber,
    String? customerId,
    String? customerName,
    String? customerOrderNumber,
    String? siteId,
    String? siteName,
    String? invoiceTo,
    String? accountNumber,
    String? deliveryLocation,
    String? description,
    String? dateRaised,
    String? raisedBy,
    String? invoiceHeader,
    String? terms,
    String? notes,
    double? totalExcludeVAT,
    double? subtotal,
    double? discountAmount,
    double? vatAmount,
    String? addressName,
    String? address1,
    String? address2,
    String? address3,
    String? address4,
    String? postcode,
    String? customerAddress1,
    String? customerAddress2,
    String? customerAddress3,
    String? customerAddress4,
    String? customerPostcode,
    String? siteAddress1,
    String? siteAddress2,
    String? siteAddress3,
    String? siteAddress4,
    String? sitePostcode,
    String? customerAddress,
    String? siteAddress,
    String? invoiceAddress,
    List<InvoiceLineEntity>? invoiceLines,
  }) {
    return InvoiceDetailEntity(
      invoiceId: invoiceId ?? this.invoiceId,
      tenantId: tenantId ?? this.tenantId,
      userId: userId ?? this.userId,
      invoiceNumber: invoiceNumber ?? this.invoiceNumber,
      customerId: customerId ?? this.customerId,
      customerName: customerName ?? this.customerName,
      customerOrderNumber: customerOrderNumber ?? this.customerOrderNumber,
      siteId: siteId ?? this.siteId,
      siteName: siteName ?? this.siteName,
      invoiceTo: invoiceTo ?? this.invoiceTo,
      accountNumber: accountNumber ?? this.accountNumber,
      deliveryLocation: deliveryLocation ?? this.deliveryLocation,
      description: description ?? this.description,
      dateRaised: dateRaised ?? this.dateRaised,
      raisedBy: raisedBy ?? this.raisedBy,
      invoiceHeader: invoiceHeader ?? this.invoiceHeader,
      terms: terms ?? this.terms,
      notes: notes ?? this.notes,
      totalExcludeVAT: totalExcludeVAT ?? this.totalExcludeVAT,
      subtotal: subtotal ?? this.subtotal,
      discountAmount: discountAmount ?? this.discountAmount,
      vatAmount: vatAmount ?? this.vatAmount,
      addressName: addressName ?? this.addressName,
      address1: address1 ?? this.address1,
      address2: address2 ?? this.address2,
      address3: address3 ?? this.address3,
      address4: address4 ?? this.address4,
      postcode: postcode ?? this.postcode,
      customerAddress1: customerAddress1 ?? this.customerAddress1,
      customerAddress2: customerAddress2 ?? this.customerAddress2,
      customerAddress3: customerAddress3 ?? this.customerAddress3,
      customerAddress4: customerAddress4 ?? this.customerAddress4,
      customerPostcode: customerPostcode ?? this.customerPostcode,
      siteAddress1: siteAddress1 ?? this.siteAddress1,
      siteAddress2: siteAddress2 ?? this.siteAddress2,
      siteAddress3: siteAddress3 ?? this.siteAddress3,
      siteAddress4: siteAddress4 ?? this.siteAddress4,
      sitePostcode: sitePostcode ?? this.sitePostcode,
      customerAddress: customerAddress ?? this.customerAddress,
      siteAddress: siteAddress ?? this.siteAddress,
      invoiceAddress: invoiceAddress ?? this.invoiceAddress,
      invoiceLines: invoiceLines ?? this.invoiceLines,
    );
  }

  double getTotalIncludingVAT() {
    double total = (totalExcludeVAT ?? 0.0) + (vatAmount ?? 0.0);
    return total;
  }
}
