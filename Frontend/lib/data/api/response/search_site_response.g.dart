// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_site_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchSiteResponse _$SearchSiteResponseFromJson(Map<String, dynamic> json) =>
    SearchSiteResponse(
      id: (json['Id'] as num?)?.toInt(),
      name: json['Name'] as String?,
      uniqueId: json['UniqueId'] as String?,
    );

Map<String, dynamic> _$SearchSiteResponseToJson(SearchSiteResponse instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'Name': instance.name,
      'UniqueId': instance.uniqueId,
    };
