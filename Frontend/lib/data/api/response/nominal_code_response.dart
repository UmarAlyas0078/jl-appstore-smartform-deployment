import 'package:json_annotation/json_annotation.dart';

part 'nominal_code_response.g.dart';

@JsonSerializable()
class NominalCodeResponse {
  @JsonKey(name: 'Id')
  final String id;

  @JsonKey(name: 'Code')
  final String code;

  @JsonKey(name: 'Description')
  final String? description;

  @JsonKey(name: 'NominalCodeType')
  final String? nominalCodeType;

  @JsonKey(name: 'IsDefault')
  final bool? isDefault;

  NominalCodeResponse({
    required this.id,
    required this.code,
    this.description,
    this.nominalCodeType,
    this.isDefault,
  });

  // Factory constructor for creating a new instance from a map
  factory NominalCodeResponse.fromJson(Map<String, dynamic> json) =>
      _$NominalCodeResponseFromJson(json);
}
