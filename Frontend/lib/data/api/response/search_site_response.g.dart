// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_site_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchSiteResponse _$SearchSiteResponseFromJson(Map<String, dynamic> json) =>
    SearchSiteResponse(
      id: (json['Id'] as num?)?.toInt(),
      name: json['Name'] as String?,
      contact: json['Contact'] as String?,
      telephone: json['Telephone'] as String?,
      isOrderNumberMandatory: json['IsOrderNumberMandatory'] as bool?,
      customerAutoId: (json['CustomerAutoId'] as num?)?.toInt(),
      customerId: json['CustomerId'] as String?,
      customerStringId: json['CustomerStringId'] as String?,
      customer: json['Customer'] as String?,
      emailAddress: json['EmailAddress'] as String?,
      impactJobPriority: json['ImpactJobPriority'] as bool?,
      fcLibraryId: (json['FCLibraryId'] as num?)?.toInt(),
      priorityId: (json['PriorityId'] as num?)?.toInt(),
      priorityStringId: json['PriorityStringId'] as String?,
      priorityDescription: json['PriorityDescription'] as String?,
      customerPriorityId: (json['CustomerPriorityId'] as num?)?.toInt(),
      accountManagerId: (json['AccountManagerId'] as num?)?.toInt(),
      accountManagerName: json['AccountManagerName'] as String?,
      customerPriorityStringId: json['CustomerPriorityStringId'] as String?,
      customerPriorityDescription:
          json['CustomerPriorityDescription'] as String?,
      address1: json['Address1'] as String?,
      address2: json['Address2'] as String?,
      address3: json['Address3'] as String?,
      address4: json['Address4'] as String?,
      postCode: json['PostCode'] as String?,
      description: json['Description'] as String?,
      jobOrderNumberMandatory: json['JobOrderNumberMandatory'] as bool?,
    );

Map<String, dynamic> _$SearchSiteResponseToJson(SearchSiteResponse instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'Name': instance.name,
      'Contact': instance.contact,
      'Telephone': instance.telephone,
      'IsOrderNumberMandatory': instance.isOrderNumberMandatory,
      'CustomerAutoId': instance.customerAutoId,
      'CustomerId': instance.customerId,
      'CustomerStringId': instance.customerStringId,
      'Customer': instance.customer,
      'EmailAddress': instance.emailAddress,
      'ImpactJobPriority': instance.impactJobPriority,
      'FCLibraryId': instance.fcLibraryId,
      'PriorityId': instance.priorityId,
      'PriorityStringId': instance.priorityStringId,
      'PriorityDescription': instance.priorityDescription,
      'CustomerPriorityId': instance.customerPriorityId,
      'AccountManagerId': instance.accountManagerId,
      'AccountManagerName': instance.accountManagerName,
      'CustomerPriorityStringId': instance.customerPriorityStringId,
      'CustomerPriorityDescription': instance.customerPriorityDescription,
      'Address1': instance.address1,
      'Address2': instance.address2,
      'Address3': instance.address3,
      'Address4': instance.address4,
      'PostCode': instance.postCode,
      'Description': instance.description,
      'JobOrderNumberMandatory': instance.jobOrderNumberMandatory,
    };
