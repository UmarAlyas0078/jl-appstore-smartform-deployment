import 'package:json_annotation/json_annotation.dart';

part 'search_customer_response.g.dart'; // This file will be generated

@JsonSerializable()
class SearchCustomerResponse {
  @JsonKey(name: 'Id')
  final int? id;

  @JsonKey(name: 'Name')
  final String? name;

  @JsonKey(name: 'UniqueId')
  final String? uniqueId;

  SearchCustomerResponse({this.id, this.name, this.uniqueId});

  factory SearchCustomerResponse.fromJson(Map<String, dynamic> json) =>
      _$SearchCustomerResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SearchCustomerResponseToJson(this);
}
