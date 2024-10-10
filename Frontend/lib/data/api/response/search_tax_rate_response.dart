import 'package:json_annotation/json_annotation.dart';

part 'search_tax_rate_response.g.dart'; // This file will be generated

@JsonSerializable()
class SearchTaxRateResponse {
  @JsonKey(name: 'Id')
  final String id;

  @JsonKey(name: 'Code')
  final String code;

  @JsonKey(name: 'Value')
  final double? value;

  @JsonKey(name: 'Description')
  final String description;

  @JsonKey(name: 'IsDefault')
  final bool isDefault;

  SearchTaxRateResponse({
    required this.id,
    required this.code,
    this.value,
    required this.description,
    required this.isDefault,
  });

  factory SearchTaxRateResponse.fromJson(Map<String, dynamic> json) =>
      _$SearchTaxRateResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SearchTaxRateResponseToJson(this);
}
