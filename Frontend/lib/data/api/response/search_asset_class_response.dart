import 'package:json_annotation/json_annotation.dart';

part 'search_asset_class_response.g.dart'; // This file will be generated

@JsonSerializable()
class SearchAssetClassResponse {
  @JsonKey(name: 'Id')
  final int? id;

  @JsonKey(name: 'Name')
  final String? name;

  @JsonKey(name: 'UniqueId')
  final String? uniqueId;

  SearchAssetClassResponse({this.id, this.name, this.uniqueId});

  factory SearchAssetClassResponse.fromJson(Map<String, dynamic> json) =>
      _$SearchAssetClassResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SearchAssetClassResponseToJson(this);
}
