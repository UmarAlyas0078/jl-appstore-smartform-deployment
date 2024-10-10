// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_site_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchSiteRequest _$SearchSiteRequestFromJson(Map<String, dynamic> json) =>
    SearchSiteRequest(
      searchFilter: json['SearchFilter'] as String,
      customerId: json['CustomerId'] as String,
    );

Map<String, dynamic> _$SearchSiteRequestToJson(SearchSiteRequest instance) =>
    <String, dynamic>{
      'SearchFilter': instance.searchFilter,
      'CustomerId': instance.customerId,
    };
