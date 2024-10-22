import 'package:json_annotation/json_annotation.dart';

part 'search_site_response.g.dart'; // This file will be generated

@JsonSerializable()
class SearchSiteResponse {
  @JsonKey(name: 'Id')
  final int? id;

  @JsonKey(name: 'Name')
  final String? name;

  @JsonKey(name: 'Contact')
  final String? contact;

  @JsonKey(name: 'Telephone')
  final String? telephone;

  @JsonKey(name: 'IsOrderNumberMandatory')
  final bool? isOrderNumberMandatory;

  @JsonKey(name: 'CustomerAutoId')
  final int? customerAutoId;

  @JsonKey(name: 'CustomerId')
  final String? customerId;

  @JsonKey(name: 'CustomerStringId')
  final String? customerStringId;

  @JsonKey(name: 'Customer')
  final String? customer;

  @JsonKey(name: 'EmailAddress')
  final String? emailAddress;

  @JsonKey(name: 'ImpactJobPriority')
  final bool? impactJobPriority;

  @JsonKey(name: 'FCLibraryId')
  final int? fcLibraryId;

  @JsonKey(name: 'PriorityId')
  final int? priorityId;

  @JsonKey(name: 'PriorityStringId')
  final String? priorityStringId;

  @JsonKey(name: 'PriorityDescription')
  final String? priorityDescription;

  @JsonKey(name: 'CustomerPriorityId')
  final int? customerPriorityId;

  @JsonKey(name: 'AccountManagerId')
  final int? accountManagerId;

  @JsonKey(name: 'AccountManagerName')
  final String? accountManagerName;

  @JsonKey(name: 'CustomerPriorityStringId')
  final String? customerPriorityStringId;

  @JsonKey(name: 'CustomerPriorityDescription')
  final String? customerPriorityDescription;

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

  @JsonKey(name: 'Description')
  final String? description;

  @JsonKey(name: 'JobOrderNumberMandatory')
  final bool? jobOrderNumberMandatory;

  SearchSiteResponse({
    this.id,
    this.name,
    this.contact,
    this.telephone,
    this.isOrderNumberMandatory,
    this.customerAutoId,
    this.customerId,
    this.customerStringId,
    this.customer,
    this.emailAddress,
    this.impactJobPriority,
    this.fcLibraryId,
    this.priorityId,
    this.priorityStringId,
    this.priorityDescription,
    this.customerPriorityId,
    this.accountManagerId,
    this.accountManagerName,
    this.customerPriorityStringId,
    this.customerPriorityDescription,
    this.address1,
    this.address2,
    this.address3,
    this.address4,
    this.postCode,
    this.description,
    this.jobOrderNumberMandatory,
  });

  factory SearchSiteResponse.fromJson(Map<String, dynamic> json) =>
      _$SearchSiteResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SearchSiteResponseToJson(this);
}
