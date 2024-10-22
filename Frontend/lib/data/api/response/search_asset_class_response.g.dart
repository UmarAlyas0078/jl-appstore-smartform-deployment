// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_asset_class_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchAssetClassResponse _$SearchAssetClassResponseFromJson(
        Map<String, dynamic> json) =>
    SearchAssetClassResponse(
      id: (json['Id'] as num?)?.toInt(),
      name: json['Name'] as String?,
      uniqueId: json['UniqueId'] as String?,
    );

Map<String, dynamic> _$SearchAssetClassResponseToJson(
        SearchAssetClassResponse instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'Name': instance.name,
      'UniqueId': instance.uniqueId,
    };
