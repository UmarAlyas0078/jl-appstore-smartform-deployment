import 'package:smart_form_deployment/domain/entity/industry_entity.dart';

class BasePagingRequest {
  final String? searchFilter;
  final int pageIndex;
  final int pageSize;
  final List<IndustryEntity>? industries;

  BasePagingRequest({
    this.searchFilter,
    required this.pageIndex,
    required this.pageSize,
    this.industries,
  });

  Map<String, dynamic> toQueryParameters() {
    Map<String, dynamic> queryParams = {
      'searchFilter': searchFilter,
      'pageIndex': pageIndex,
      'pageSize': pageSize,
    };
    if (industries != null && industries!.isNotEmpty) {
      for (var industry in industries!) {
        queryParams.putIfAbsent("industryId", () => []).add(industry.id);
      }
    }

    return queryParams;
  }
}
