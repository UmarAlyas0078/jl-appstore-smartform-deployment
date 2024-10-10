import 'package:json_annotation/json_annotation.dart';

part 'invoice_lines.g.dart';

@JsonSerializable()
class InvoiceLines {
  @JsonKey(name: 'InvoiceLineId')
  final String? invoiceLineId;
  @JsonKey(name: 'Id')
  final int? id;
  @JsonKey(name: 'TenantId')
  final String? tenantId;
  @JsonKey(name: 'UserId')
  final int? userId;
  @JsonKey(name: 'Description')
  final String? description;
  @JsonKey(name: 'Qty')
  final int? qty;
  @JsonKey(name: 'CostPerUnit')
  final int? costPerUnit;
  @JsonKey(name: 'SellPerUnit')
  final int? sellPerUnit;
  @JsonKey(name: 'DiscountAmount')
  final int? discountAmount;
  @JsonKey(name: 'VatRate')
  final int? vatRate;
  @JsonKey(name: 'Total')
  final int? total;
  @JsonKey(name: 'InvoiceId')
  final String? invoiceId;
  @JsonKey(name: 'Deleted')
  final bool? deleted;
  @JsonKey(name: 'TaxCodeId')
  final String? taxCodeId;
  @JsonKey(name: 'TaxCodeDescription')
  final String? taxCodeDescription;
  @JsonKey(name: 'NominalCodeId')
  final String? nominalCodeId;
  @JsonKey(name: 'NominalCode')
  final String? nominalCode;
  @JsonKey(name: 'NominalCodeDescription')
  final String? nominalCodeDescription;

  InvoiceLines({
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

  factory InvoiceLines.fromJson(Map<String, dynamic> json) =>
      _$InvoiceLinesFromJson(json);

  Map<String, dynamic> toJson() => _$InvoiceLinesToJson(this);
}
