import 'package:json_annotation/json_annotation.dart';

part 'customer_type_response.g.dart';

@JsonSerializable()
class CustomerTypeResponse {
  @JsonKey(name: 'UniqueId')
  final String? uniqueId;

  @JsonKey(name: 'Id')
  final int? id;

  @JsonKey(name: 'StringId')
  final String? stringId;

  @JsonKey(name: 'Description')
  final String? description;

  @JsonKey(name: 'DisplayOrder')
  final int? displayOrder;

  @JsonKey(name: 'IsDefault')
  final bool? isDefault;

  @JsonKey(name: 'IsOpen')
  final bool? isOpen;

  CustomerTypeResponse({
    required this.uniqueId,
    required this.id,
    this.stringId,
    required this.description,
    required this.displayOrder,
    required this.isDefault,
    required this.isOpen,
  });

  factory CustomerTypeResponse.fromJson(Map<String, dynamic> json) =>
      _$CustomerTypeResponseFromJson(json);
}
