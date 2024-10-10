import 'package:json_annotation/json_annotation.dart';

part 'create_site_request.g.dart';

@JsonSerializable(explicitToJson: true)
class CreateSiteRequest {
  @JsonKey(name: 'CustomerId')
  final int? customerId;

  @JsonKey(name: 'UserId')
  final int? userId;

  @JsonKey(name: 'Latitude')
  final double? latitude;

  @JsonKey(name: 'Longitude')
  final double? longitude;

  @JsonKey(name: 'Name')
  final String? name;

  @JsonKey(name: 'AreaId')
  final int? areaId;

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

  @JsonKey(name: 'ContactFirstName')
  final String? contactFirstName;

  @JsonKey(name: 'ContactLastName')
  final String? contactLastName;

  @JsonKey(name: 'ContactPosition')
  final String? contactPosition;

  @JsonKey(name: 'ContactEmail')
  final String? contactEmail;

  @JsonKey(name: 'ContactTelephone')
  final String? contactTelephone;

  @JsonKey(name: 'CustomReference')
  final String? customReference;

  @JsonKey(name: 'TagIds')
  final List<String?>? tagIds;

  @JsonKey(name: 'SellingRateId')
  final int? sellingRateId;

  @JsonKey(name: 'AutoGenerateSiteIsEnabled')
  final bool? autoGenerateSiteIsEnabled;

  @JsonKey(name: 'AccountNumber')
  final String? accountNumber;

  @JsonKey(name: 'AccountManagerId')
  final int? accountManagerId;

  CreateSiteRequest({
    this.customerId,
    this.userId,
    this.latitude,
    this.longitude,
    this.name,
    this.areaId,
    this.address1,
    this.address2,
    this.address3,
    this.address4,
    this.postcode,
    this.telephone,
    this.contactFirstName,
    this.contactLastName,
    this.contactPosition,
    this.contactEmail,
    this.contactTelephone,
    this.customReference,
    this.tagIds,
    this.sellingRateId,
    this.autoGenerateSiteIsEnabled,
    this.accountNumber,
    this.accountManagerId,
  });

  Map<String, dynamic> toJson() => _$CreateSiteRequestToJson(this);
}
