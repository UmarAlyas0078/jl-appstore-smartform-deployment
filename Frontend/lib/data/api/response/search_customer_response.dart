import 'package:json_annotation/json_annotation.dart';

part 'search_customer_response.g.dart'; // This file will be generated

@JsonSerializable()
class SearchCustomerResponse {
  @JsonKey(name: 'Id')
  final int? id;

  @JsonKey(name: 'StringId')
  final String? stringId;

  @JsonKey(name: 'Name')
  final String? name;

  @JsonKey(name: 'Address1')
  final String? address1;

  @JsonKey(name: 'Address2')
  final String? address2;

  @JsonKey(name: 'Address3')
  final String? address3;

  @JsonKey(name: 'Address4')
  final String? address4;

  @JsonKey(name: 'PostCode')
  final String? postCode;

  @JsonKey(name: 'Contact')
  final String? contact;

  @JsonKey(name: 'EmailAddress')
  final String? emailAddress;

  @JsonKey(name: 'Telephone')
  final String? telephone;

  @JsonKey(name: 'AccountManagerId')
  final int? accountManagerId;

  @JsonKey(name: 'AccountManagerName')
  final String? accountManagerName;

  @JsonKey(name: 'IsOrderNumberMandatory')
  final bool? isOrderNumberMandatory;

  @JsonKey(name: 'FCLibraryId')
  final int? fcLibraryId;

  @JsonKey(name: 'ImpactJobPriority')
  final bool? impactJobPriority;

  SearchCustomerResponse({
    this.id,
    this.stringId,
    this.name,
    this.address1,
    this.address2,
    this.address3,
    this.address4,
    this.postCode,
    this.contact,
    this.emailAddress,
    this.telephone,
    this.accountManagerId,
    this.accountManagerName,
    this.isOrderNumberMandatory,
    this.fcLibraryId,
    this.impactJobPriority,
  });

  factory SearchCustomerResponse.fromJson(Map<String, dynamic> json) =>
      _$SearchCustomerResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SearchCustomerResponseToJson(this);
}
