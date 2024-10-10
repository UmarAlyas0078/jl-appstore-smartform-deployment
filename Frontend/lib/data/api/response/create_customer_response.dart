import 'package:json_annotation/json_annotation.dart';

part 'create_customer_response.g.dart';

@JsonSerializable()
class CreateCustomerResponse {
  @JsonKey(name: 'CustomerId')
  final int? customerId;

  @JsonKey(name: 'CustomerUniqueId')
  final String? customerUniqueId;

  @JsonKey(name: 'CustomerStringId')
  final String? customerStringId;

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

  @JsonKey(name: 'CustomerTelephone')
  final String? customerTelephone;

  @JsonKey(name: 'CustomerContactTelephone')
  final String? customerContactTelephone;

  @JsonKey(name: 'CustomerContactName')
  final String? customerContactName;

  @JsonKey(name: 'CustomerEmailAddress')
  final String? customerEmailAddress;

  @JsonKey(name: 'AccountManagerId')
  final int? accountManagerId;

  @JsonKey(name: 'SiteId')
  final int? siteId;

  @JsonKey(name: 'SiteName')
  final String? siteName;

  @JsonKey(name: 'SiteAddress1')
  final String? siteAddress1;

  @JsonKey(name: 'SiteAddress2')
  final String? siteAddress2;

  @JsonKey(name: 'SiteAddress3')
  final String? siteAddress3;

  @JsonKey(name: 'SiteAddress4')
  final String? siteAddress4;

  @JsonKey(name: 'SitePostcode')
  final String? sitePostcode;

  @JsonKey(name: 'SiteContactName')
  final String? siteContactName;

  @JsonKey(name: 'SiteTelephone')
  final String? siteTelephone;

  @JsonKey(name: 'SiteEmailAddress')
  final String? siteEmailAddress;

  CreateCustomerResponse({
    this.customerId,
    this.customerUniqueId,
    this.customerStringId,
    this.customerName,
    this.customerAddress1,
    this.customerAddress2,
    this.customerAddress3,
    this.customerAddress4,
    this.customerPostcode,
    this.customerTelephone,
    this.customerContactTelephone,
    this.customerContactName,
    this.customerEmailAddress,
    this.accountManagerId,
    this.siteId,
    this.siteName,
    this.siteAddress1,
    this.siteAddress2,
    this.siteAddress3,
    this.siteAddress4,
    this.sitePostcode,
    this.siteContactName,
    this.siteTelephone,
    this.siteEmailAddress,
  });

  factory CreateCustomerResponse.fromJson(Map<String, dynamic> json) =>
      _$CreateCustomerResponseFromJson(json);

}
