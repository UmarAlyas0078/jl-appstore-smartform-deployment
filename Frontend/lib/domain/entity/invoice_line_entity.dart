class InvoiceLineEntity {
  final String? invoiceLineId;
  final int? id;
  final String? tenantId;
  final int? userId;
  final String? description;
  final int? qty;
  final double? costPerUnit;
  final double? sellPerUnit;
  final double? discountAmount;
  final double? vatRate;
  final double? total;
  final String? invoiceId;
  final bool? deleted;
  final String? taxCodeId;
  final String? taxCodeDescription;
  final String? nominalCodeId;
  final String? nominalCode;
  final String? nominalCodeDescription;

  InvoiceLineEntity({
    this.invoiceLineId,
    this.id,
    this.tenantId,
    this.userId,
    this.description,
    this.qty,
    this.costPerUnit,
    this.sellPerUnit,
    this.discountAmount,
    this.vatRate,
    this.total,
    this.invoiceId,
    this.deleted,
    this.taxCodeId,
    this.taxCodeDescription,
    this.nominalCodeId,
    this.nominalCode,
    this.nominalCodeDescription,
  });

  InvoiceLineEntity copyWith({
    String? nominalCodeId,
    String? nominalCode,
    String? nominalCodeDescription,
  }) {
    return InvoiceLineEntity(
      invoiceLineId: invoiceLineId,
      id: id,
      tenantId: tenantId,
      userId: userId,
      description: description,
      qty: qty,
      costPerUnit: costPerUnit,
      sellPerUnit: sellPerUnit,
      discountAmount: discountAmount,
      vatRate: vatRate,
      total: total,
      invoiceId: invoiceId,
      deleted: deleted,
      taxCodeId: taxCodeId,
      taxCodeDescription: taxCodeDescription,
      nominalCodeId: nominalCodeId ?? this.nominalCodeId,
      nominalCode: nominalCode ?? this.nominalCode,
      nominalCodeDescription: nominalCodeDescription ?? this.nominalCodeDescription,
    );
  }
}

class InvoicesEntity {
  String? invoiceId;
  String? tenantId;
  int? userId;
  String? invoiceNumber;
  String? customerId;
  String? customerName;
  String? customerOrerNumber;
  String? siteId;
  String? siteName;
  String? invoiceTo;
  String? accountNumber;
  String? deliveryLocation;
  String? description;
  DateTime? dateRaised;
  String? raisedBy;
  String? invoiceHeader;
  String? terms;
  String? notes;
  double? totalExcludeVAT;
  double? subtotal;
  double? discountAmount;
  double? vatAmount;
  String? addressName;
  String? address1;
  String? address2;
  String? address3;
  String? address4;
  String? postcode;
  String? customerAddress;
  String? siteAddress;
  String? invoiceAddress;
  List<InvoiceLineEntity>? lines;

  InvoicesEntity({
    this.invoiceId,
    this.tenantId,
    this.userId,
    this.invoiceNumber,
    this.customerId,
    this.customerName,
    this.customerOrerNumber,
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
    this.customerAddress,
    this.siteAddress,
    this.invoiceAddress,
    this.lines,
  });
}
