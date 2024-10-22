// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_trade_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchTradeResponse _$SearchTradeResponseFromJson(Map<String, dynamic> json) =>
    SearchTradeResponse(
      id: (json['Id'] as num?)?.toInt(),
      name: json['Name'] as String?,
      uniqueId: json['UniqueId'] as String?,
    );

Map<String, dynamic> _$SearchTradeResponseToJson(
        SearchTradeResponse instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'Name': instance.name,
      'UniqueId': instance.uniqueId,
    };
