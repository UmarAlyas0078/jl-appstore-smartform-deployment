class InvoiceLinesEntity {
  final String? invoiceLineId;
  final int? id;
  final String? tenantId;
  final int? userId;
  final String? description;
  final int? qty;
  final int? costPerUnit;
  final int? sellPerUnit;
  final int? discountAmount;
  final int? vatRate;
  final int? total;
  final String? invoiceId;
  final bool? deleted;
  final String? taxCodeId;
  final String? taxCodeDescription;
  final String? nominalCodeId;
  final String? nominalCode;
  final String? nominalCodeDescription;

  InvoiceLinesEntity({
    required this.invoiceLineId,
    required this.id,
    required this.tenantId,
    required this.userId,
    required this.description,
    required this.qty,
    required this.costPerUnit,
    required this.sellPerUnit,
    required this.discountAmount,
    required this.vatRate,
    required this.total,
    required this.invoiceId,
    required this.deleted,
    required this.taxCodeId,
    required this.taxCodeDescription,
    required this.nominalCodeId,
    required this.nominalCode,
    required this.nominalCodeDescription,
  });
}
