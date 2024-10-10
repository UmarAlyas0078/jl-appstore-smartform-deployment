import 'invoice_update_version_entity.dart';

class NominalCodeUpdateEntity {
  final String? uniqueId;
  final int? autoId;
  final String? tenantId;
  final int? userId;
  final String? description;
  final int? qty;
  final double? costPerUnit;
  final double? sellPerUnit;
  final double? discountAmount;
  final double? discountPercentage;
  final int? vatRate;
  final double? total;
  final String? invoiceGuid;
  final String? nominalCodeId;
  final String? nominalCode;
  final String? nominalCodeDescription;
  final String? taxCodeId;
  final String? taxCodeDescription;
  final String? createdAt;
  final String? updatedAt;
  final bool? deleted;
  final InvoiceUpdateVersionEntity version;

  NominalCodeUpdateEntity({
    this.uniqueId,
    this.autoId,
    this.tenantId,
    this.userId,
    this.description,
    this.qty,
    this.costPerUnit,
    this.sellPerUnit,
    this.discountAmount,
    this.discountPercentage,
    this.vatRate,
    this.total,
    this.invoiceGuid,
    this.nominalCodeId,
    this.nominalCode,
    this.nominalCodeDescription,
    this.taxCodeId,
    this.taxCodeDescription,
    this.createdAt,
    this.updatedAt,
    this.deleted,
    required this.version,
  });
}
