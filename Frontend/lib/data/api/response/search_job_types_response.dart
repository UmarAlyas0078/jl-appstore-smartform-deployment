import 'package:json_annotation/json_annotation.dart';

part 'search_job_types_response.g.dart'; // This file will be generated

@JsonSerializable()
class SearchJobTypesResponse {
  @JsonKey(name: 'Id')
  final int? id;

  @JsonKey(name: 'StringId')
  final String? stringId;

  @JsonKey(name: 'Name')
  final String? name;

  @JsonKey(name: 'UniqueId')
  final String? uniqueId;

  SearchJobTypesResponse({this.id, this.stringId, this.name, this.uniqueId});

  factory SearchJobTypesResponse.fromJson(Map<String, dynamic> json) =>
      _$SearchJobTypesResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SearchJobTypesResponseToJson(this);
}
