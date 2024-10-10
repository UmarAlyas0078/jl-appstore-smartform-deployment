import 'package:json_annotation/json_annotation.dart';

part 'invoice_line_response.g.dart';

@JsonSerializable()
class InvoiceLineResponse {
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
  final double? costPerUnit;

  @JsonKey(name: 'SellPerUnit')
  final double? sellPerUnit;

  @JsonKey(name: 'DiscountAmount')
  final double? discountAmount;

  @JsonKey(name: 'VatRate')
  final double? vatRate;

  @JsonKey(name: 'Total')
  final double? total;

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

  InvoiceLineResponse({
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

  factory InvoiceLineResponse.fromJson(Map<String, dynamic> json) =>
      _$InvoiceLineResponseFromJson(json);

}
