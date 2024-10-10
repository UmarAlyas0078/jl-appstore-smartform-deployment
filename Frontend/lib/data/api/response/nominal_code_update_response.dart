import 'package:json_annotation/json_annotation.dart';

import 'invoice_update_version_response.dart';

part 'nominal_code_update_response.g.dart';

@JsonSerializable()
class NominalCodeUpdateResponse {
  @JsonKey(name: 'uniqueId')
  final String? uniqueId;

  @JsonKey(name: 'autoId')
  final int? autoId;

  @JsonKey(name: 'tenantId')
  final String? tenantId;

  @JsonKey(name: 'userId')
  final int? userId;

  @JsonKey(name: 'description')
  final String? description;

  @JsonKey(name: 'qty')
  final int? qty;

  @JsonKey(name: 'costPerUnit')
  final double? costPerUnit;

  @JsonKey(name: 'sellPerUnit')
  final double? sellPerUnit;

  @JsonKey(name: 'discountAmount')
  final double? discountAmount;

  @JsonKey(name: 'discountPercentage')
  final double? discountPercentage;

  @JsonKey(name: 'vatRate')
  final int? vatRate;

  @JsonKey(name: 'total')
  final double? total;

  @JsonKey(name: 'invoiceGuid')
  final String? invoiceGuid;

  @JsonKey(name: 'nominalCodeId')
  final String? nominalCodeId;

  @JsonKey(name: 'nominalCode')
  final String? nominalCode;

  @JsonKey(name: 'nominalCodeDescription')
  final String? nominalCodeDescription;

  @JsonKey(name: 'taxCodeId')
  final String? taxCodeId;

  @JsonKey(name: 'taxCodeDescription')
  final String? taxCodeDescription;

  @JsonKey(name: 'createdAt')
  final String? createdAt;

  @JsonKey(name: 'updatedAt')
  final String? updatedAt;

  @JsonKey(name: 'deleted')
  final bool? deleted;

  @JsonKey(name: 'version')
  final InvoiceUpdateVersionResponse version;

  NominalCodeUpdateResponse(
      {required this.uniqueId,
      required this.autoId,
      required this.tenantId,
      required this.userId,
      required this.description,
      required this.qty,
      required this.costPerUnit,
      required this.sellPerUnit,
      required this.discountAmount,
      required this.discountPercentage,
      required this.vatRate,
      required this.total,
      required this.invoiceGuid,
      required this.nominalCodeId,
      required this.nominalCode,
      required this.nominalCodeDescription,
      required this.taxCodeId,
      required this.taxCodeDescription,
      required this.createdAt,
      required this.updatedAt,
      required this.deleted,
      required this.version});

  factory NominalCodeUpdateResponse.fromJson(Map<String, dynamic> json) => _$NominalCodeUpdateResponseFromJson(json);
}
