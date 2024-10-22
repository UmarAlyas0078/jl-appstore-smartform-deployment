// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_job_types_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchJobTypesResponse _$SearchJobTypesResponseFromJson(
        Map<String, dynamic> json) =>
    SearchJobTypesResponse(
      id: (json['Id'] as num?)?.toInt(),
      stringId: json['StringId'] as String?,
      name: json['Name'] as String?,
      uniqueId: json['UniqueId'] as String?,
    );

Map<String, dynamic> _$SearchJobTypesResponseToJson(
        SearchJobTypesResponse instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'StringId': instance.stringId,
      'Name': instance.name,
      'UniqueId': instance.uniqueId,
    };
