// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_tags_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerTagsResponse _$CustomerTagsResponseFromJson(
        Map<String, dynamic> json) =>
    CustomerTagsResponse(
      title: json['Title'] as String?,
      id: json['Id'] as String?,
      tagAssociationsStr: json['TagAssociationsStr'] as String?,
      tagId: json['TagId'] as String?,
    );

Map<String, dynamic> _$CustomerTagsResponseToJson(
        CustomerTagsResponse instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'Title': instance.title,
      'TagAssociationsStr': instance.tagAssociationsStr,
      'TagId': instance.tagId,
    };
