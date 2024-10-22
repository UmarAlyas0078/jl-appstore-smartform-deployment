import 'package:json_annotation/json_annotation.dart';

part 'search_trade_response.g.dart'; // This file will be generated

@JsonSerializable()
class SearchTradeResponse {
  @JsonKey(name: 'Id')
  final int? id;

  @JsonKey(name: 'Name')
  final String? name;

  @JsonKey(name: 'UniqueId')
  final String? uniqueId;

  SearchTradeResponse({this.id, this.name, this.uniqueId});

  factory SearchTradeResponse.fromJson(Map<String, dynamic> json) =>
      _$SearchTradeResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SearchTradeResponseToJson(this);
}
