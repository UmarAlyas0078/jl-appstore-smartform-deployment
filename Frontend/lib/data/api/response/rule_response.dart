import 'package:json_annotation/json_annotation.dart';

import '../request/company_form_request.dart';

part 'rule_response.g.dart'; // This file will be generated

@JsonSerializable()
class RuleResponse {
  @JsonKey(name: 'Id')
  final int? id;

  @JsonKey(name: 'UniqueId')
  final String? uniqueId;

  @JsonKey(name: 'TenantId')
  final String? tenantId;

  @JsonKey(name: 'Name')
  final String? name;

  @JsonKey(name: 'CustomerId')
  final int? customerId;

  @JsonKey(name: 'SiteId')
  final int? siteId;

  @JsonKey(name: 'Forms')
  final List<CompanyFormRequest>? listForms;

  @JsonKey(name: 'AssetClassIds')
  final List<int>? listAssetClass;

  @JsonKey(name: 'JobTypeIds')
  final List<int>? jobTypeIds;

  @JsonKey(name: 'TradeGuids')
  final List<String>? tradeIds;

  @JsonKey(name: 'IsDeleted')
  final bool? isDeleted;

  @JsonKey(name: 'UpdatedAt')
  final String? updatedAt;

  @JsonKey(name: 'CreatedAt')
  final String? createdAt;

  @JsonKey(name: 'RowVersion')
  final String? rowVersion;

  RuleResponse({
    required this.id,
    required this.uniqueId,
    required this.name,
    required this.tenantId,
    required this.customerId,
    required this.siteId,
    required this.listForms,
    required this.listAssetClass,
    required this.jobTypeIds,
    required this.tradeIds,
    required this.isDeleted,
    required this.createdAt,
    required this.updatedAt,
    required this.rowVersion,
  });

  factory RuleResponse.fromJson(Map<String, dynamic> json) =>
      _$RuleResponseFromJson(json);

  Map<String, dynamic> toJson() => _$RuleResponseToJson(this);
}
