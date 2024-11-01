import 'package:json_annotation/json_annotation.dart';

part 'search_site_response.g.dart'; // This file will be generated

@JsonSerializable()
class SearchSiteResponse {
  @JsonKey(name: 'Id')
  final int? id;

  @JsonKey(name: 'Name')
  final String? name;

  @JsonKey(name: 'UniqueId')
  final String? uniqueId;

  @JsonKey(name: 'CustomerId')
  final int? customerId;

  @JsonKey(name: 'CustomerStringId')
  final String? customerStringId;

  @JsonKey(name: 'CustomerName')
  final String? customerName;

  @JsonKey(name: 'JobTypeIds')
  final String? jobTypeIds;

  @JsonKey(name: 'JobCategoryIds')
  final String? jobCategoryIds;

  @JsonKey(name: 'Contact')
  final String? contact;

  @JsonKey(name: 'Postcode')
  final String? postCode;

  @JsonKey(name: 'Telephone')
  final String? telephone;

  SearchSiteResponse({
    this.id,
    this.name,
    this.uniqueId,
    this.customerId,
    this.customerStringId,
    this.customerName,
    this.jobTypeIds,
    this.jobCategoryIds,
    this.contact,
    this.postCode,
    this.telephone,
  });

  factory SearchSiteResponse.fromJson(Map<String, dynamic> json) =>
      _$SearchSiteResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SearchSiteResponseToJson(this);
}
