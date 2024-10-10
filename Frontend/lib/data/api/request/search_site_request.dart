import 'package:json_annotation/json_annotation.dart';
part 'search_site_request.g.dart';

@JsonSerializable(explicitToJson: true)
class SearchSiteRequest {
  @JsonKey(name: 'SearchFilter')
  final String searchFilter;
  @JsonKey(name: 'CustomerId')
  final String customerId;

  SearchSiteRequest({
    required this.searchFilter,
    required this.customerId,
  });

  Map<String, dynamic> toJson() => _$SearchSiteRequestToJson(this);
}
