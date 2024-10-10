// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_type_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerTypeResponse _$CustomerTypeResponseFromJson(
        Map<String, dynamic> json) =>
    CustomerTypeResponse(
      uniqueId: json['UniqueId'] as String?,
      id: (json['Id'] as num?)?.toInt(),
      stringId: json['StringId'] as String?,
      description: json['Description'] as String?,
      displayOrder: (json['DisplayOrder'] as num?)?.toInt(),
      isDefault: json['IsDefault'] as bool?,
      isOpen: json['IsOpen'] as bool?,
    );

Map<String, dynamic> _$CustomerTypeResponseToJson(
        CustomerTypeResponse instance) =>
    <String, dynamic>{
      'UniqueId': instance.uniqueId,
      'Id': instance.id,
      'StringId': instance.stringId,
      'Description': instance.description,
      'DisplayOrder': instance.displayOrder,
      'IsDefault': instance.isDefault,
      'IsOpen': instance.isOpen,
    };
