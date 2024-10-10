import 'package:json_annotation/json_annotation.dart';

part 'create_site_response.g.dart';

@JsonSerializable()
class CreateSiteResponse {
  @JsonKey(name: 'Id')
  final int? id;

  @JsonKey(name: 'Name')
  final String? name;

  @JsonKey(name: 'UniqueId')
  final String? uniqueId;

  @JsonKey(name: 'Address1')
  final String? address1;

  @JsonKey(name: 'Address2')
  final String? address2;

  @JsonKey(name: 'Address3')
  final String? address3;

  @JsonKey(name: 'Address4')
  final String? address4;

  @JsonKey(name: 'Postcode')
  final String? postcode;

  @JsonKey(name: 'Telephone')
  final String? telephone;

  @JsonKey(name: 'ContactName')
  final String? contactName;

  @JsonKey(name: 'ContactTelephone')
  final String? contactTelephone;

  @JsonKey(name: 'ContactEmailAddress')
  final String? contactEmailAddress;

  @JsonKey(name: 'CustomerId')
  final int? customerId;

  @JsonKey(name: 'CustomerName')
  final String? customerName;

  @JsonKey(name: 'CustomerAddress1')
  final String? customerAddress1;

  @JsonKey(name: 'CustomerAddress2')
  final String? customerAddress2;

  @JsonKey(name: 'CustomerAddress3')
  final String? customerAddress3;

  @JsonKey(name: 'CustomerAddress4')
  final String? customerAddress4;

  @JsonKey(name: 'CustomerPostcode')
  final String? customerPostcode;

  @JsonKey(name: 'AccountManagerId')
  final int? accountManagerId;

  @JsonKey(name: 'AccountManager')
  final String? accountManager;

  @JsonKey(name: 'IsOrderNumberMandatory')
  final bool? isOrderNumberMandatory;

  CreateSiteResponse({
    this.id,
    this.name,
    this.uniqueId,
    this.address1,
    this.address2,
    this.address3,
    this.address4,
    this.postcode,
    this.telephone,
    this.contactName,
    this.contactTelephone,
    this.contactEmailAddress,
    this.customerId,
    this.customerName,
    this.customerAddress1,
    this.customerAddress2,
    this.customerAddress3,
    this.customerAddress4,
    this.customerPostcode,
    this.accountManagerId,
    this.accountManager,
    this.isOrderNumberMandatory,
  });

  factory CreateSiteResponse.fromJson(Map<String, dynamic> json) =>
      _$CreateSiteResponseFromJson(json);

}
