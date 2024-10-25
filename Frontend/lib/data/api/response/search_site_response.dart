import 'package:json_annotation/json_annotation.dart';

part 'search_site_response.g.dart'; // This file will be generated

@JsonSerializable()
class SearchSiteResponse {
  @JsonKey(name: 'Id')
  final int? id;

  @JsonKey(name: 'Name')
  final String? name;

  @JsonKey(name: 'UniqueId')
  final String? uniqueId;

  SearchSiteResponse({this.id, this.name, this.uniqueId});

  factory SearchSiteResponse.fromJson(Map<String, dynamic> json) =>
      _$SearchSiteResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SearchSiteResponseToJson(this);
}
