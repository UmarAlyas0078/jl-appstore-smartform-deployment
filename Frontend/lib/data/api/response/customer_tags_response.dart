import 'package:json_annotation/json_annotation.dart';

part 'customer_tags_response.g.dart';

@JsonSerializable()
class CustomerTagsResponse {
  @JsonKey(name: 'Id')
  final String? id;

  @JsonKey(name: 'Title')
  final String? title;

  @JsonKey(name: 'TagAssociationsStr')
  final String? tagAssociationsStr;

  @JsonKey(name: 'TagId')
  final String? tagId;

  CustomerTagsResponse({
    required this.title,
    required this.id,
    this.tagAssociationsStr,
    required this.tagId
  });

  factory CustomerTagsResponse.fromJson(Map<String, dynamic> json) =>
      _$CustomerTagsResponseFromJson(json);
}
