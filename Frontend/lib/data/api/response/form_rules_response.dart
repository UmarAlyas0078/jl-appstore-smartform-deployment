import 'package:json_annotation/json_annotation.dart';

part 'form_rules_response.g.dart';

@JsonSerializable(explicitToJson: true)
class FormRulesResponse {
  @JsonKey(name: 'Id')
  final int? id;

  @JsonKey(name: 'Name')
  final String? name;

  @JsonKey(name: 'CustomerId')
  final int? customerId;

  @JsonKey(name: 'CustomerName')
  final String? customerName;

  @JsonKey(name: 'SiteName')
  final String? siteName;

  @JsonKey(name: 'SiteId')
  final int? siteId;

  @JsonKey(name: 'AssetClasses')
  final List<AssetClass>? assetClasses;

  @JsonKey(name: 'JobTypes')
  final List<JobType>? jobTypes;

  @JsonKey(name: 'Trades')
  final List<Trade>? trades; // Empty list, so keeping it as dynamic

  @JsonKey(name: 'Forms')
  final List<Form>? forms;

  FormRulesResponse({
    required this.id,
    required this.name,
    required this.customerId,
    required this.customerName,
    required this.siteName,
    required this.siteId,
    required this.assetClasses,
    required this.jobTypes,
    required this.trades,
    required this.forms,
  });

  factory FormRulesResponse.fromJson(Map<String, dynamic> json) =>
      _$FormRulesResponseFromJson(json);
}

@JsonSerializable()
class JobType {
  @JsonKey(name: 'Id')
  final int? id;

  @JsonKey(name: 'Name')
  final String? name;

  @JsonKey(name: 'UniqueId')
  final String? uniqueId;

  JobType({
    required this.id,
    required this.name,
    required this.uniqueId,
  });

  factory JobType.fromJson(Map<String, dynamic> json) =>
      _$JobTypeFromJson(json);

  Map<String, dynamic> toJson() => _$JobTypeToJson(this);
}

@JsonSerializable()
class Trade {
  @JsonKey(name: 'Id')
  final int? id;

  @JsonKey(name: 'Name')
  final String? name;

  @JsonKey(name: 'UniqueId')
  final String? uniqueId;

  Trade({
    required this.id,
    required this.name,
    required this.uniqueId,
  });

  factory Trade.fromJson(Map<String, dynamic> json) => _$TradeFromJson(json);

  Map<String, dynamic> toJson() => _$TradeToJson(this);
}

@JsonSerializable()
class AssetClass {
  @JsonKey(name: 'Id')
  final int? id;

  @JsonKey(name: 'Name')
  final String? name;

  @JsonKey(name: 'UniqueId')
  final String? uniqueId;

  AssetClass({
    required this.id,
    required this.name,
    required this.uniqueId,
  });

  factory AssetClass.fromJson(Map<String, dynamic> json) => _$AssetClassFromJson(json);

  Map<String, dynamic> toJson() => _$AssetClassToJson(this);
}

@JsonSerializable(explicitToJson: true)
class Form {
  @JsonKey(name: 'Id')
  final int? id;

  @JsonKey(name: 'FormId')
  final int? formId;

  @JsonKey(name: 'Name')
  final String? name;

  @JsonKey(name: 'IsRequiredOnVisit')
  final bool? isRequiredOnVisit;

  @JsonKey(name: 'IsRequiredOnAsset')
  final bool? isRequiredOnAsset;

  @JsonKey(name: 'IsAsset')
  final bool? isAsset;

  @JsonKey(name: 'IsVisit')
  final bool? isVisit;

  @JsonKey(name: 'ShowOns')
  final List<ShowOn>? showOns;

  Form({
    required this.id,
    required this.formId,
    required this.name,
    required this.isRequiredOnVisit,
    required this.isRequiredOnAsset,
    required this.isAsset,
    required this.isVisit,
    required this.showOns,
  });

  factory Form.fromJson(Map<String, dynamic> json) => _$FormFromJson(json);

  Map<String, dynamic> toJson() => _$FormToJson(this);
}

@JsonSerializable()
class ShowOn {
  @JsonKey(name: 'Id')
  final int? id;

  @JsonKey(name: 'Name')
  final String? name;

  ShowOn({
    required this.id,
    required this.name,
  });

  factory ShowOn.fromJson(Map<String, dynamic> json) => _$ShowOnFromJson(json);

  Map<String, dynamic> toJson() => _$ShowOnToJson(this);
}
