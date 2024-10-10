// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_site_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateSiteRequest _$CreateSiteRequestFromJson(Map<String, dynamic> json) =>
    CreateSiteRequest(
      customerId: (json['CustomerId'] as num?)?.toInt(),
      userId: (json['UserId'] as num?)?.toInt(),
      latitude: (json['Latitude'] as num?)?.toDouble(),
      longitude: (json['Longitude'] as num?)?.toDouble(),
      name: json['Name'] as String?,
      areaId: (json['AreaId'] as num?)?.toInt(),
      address1: json['Address1'] as String?,
      address2: json['Address2'] as String?,
      address3: json['Address3'] as String?,
      address4: json['Address4'] as String?,
      postcode: json['Postcode'] as String?,
      telephone: json['Telephone'] as String?,
      contactFirstName: json['ContactFirstName'] as String?,
      contactLastName: json['ContactLastName'] as String?,
      contactPosition: json['ContactPosition'] as String?,
      contactEmail: json['ContactEmail'] as String?,
      contactTelephone: json['ContactTelephone'] as String?,
      customReference: json['CustomReference'] as String?,
      tagIds:
          (json['TagIds'] as List<dynamic>?)?.map((e) => e as String?).toList(),
      sellingRateId: (json['SellingRateId'] as num?)?.toInt(),
      autoGenerateSiteIsEnabled: json['AutoGenerateSiteIsEnabled'] as bool?,
      accountNumber: json['AccountNumber'] as String?,
      accountManagerId: (json['AccountManagerId'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CreateSiteRequestToJson(CreateSiteRequest instance) =>
    <String, dynamic>{
      'CustomerId': instance.customerId,
      'UserId': instance.userId,
      'Latitude': instance.latitude,
      'Longitude': instance.longitude,
      'Name': instance.name,
      'AreaId': instance.areaId,
      'Address1': instance.address1,
      'Address2': instance.address2,
      'Address3': instance.address3,
      'Address4': instance.address4,
      'Postcode': instance.postcode,
      'Telephone': instance.telephone,
      'ContactFirstName': instance.contactFirstName,
      'ContactLastName': instance.contactLastName,
      'ContactPosition': instance.contactPosition,
      'ContactEmail': instance.contactEmail,
      'ContactTelephone': instance.contactTelephone,
      'CustomReference': instance.customReference,
      'TagIds': instance.tagIds,
      'SellingRateId': instance.sellingRateId,
      'AutoGenerateSiteIsEnabled': instance.autoGenerateSiteIsEnabled,
      'AccountNumber': instance.accountNumber,
      'AccountManagerId': instance.accountManagerId,
    };
