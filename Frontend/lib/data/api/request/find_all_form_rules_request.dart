class FindAllFormRulesRequest {
  final String? searchTerm;
  final List<int>? jobTypeId;
  final List<int>? siteId;
  final List<int>? customerId;
  final List<int>? assetClassId;
  final List<String>? tradeId;
  final int? pageNumber;
  final int? pageSize;

  FindAllFormRulesRequest({
    required this.pageNumber,
    required this.pageSize,
    this.customerId,
    this.siteId,
    this.jobTypeId,
    this.assetClassId,
    this.tradeId,
    this.searchTerm,
  });

  Map<String, dynamic> toQueryParameters() {
    return {
      'pageIndex': pageNumber?.toString() ?? '',
      'pageSize': pageSize?.toString() ?? '',
      'jobTypeId': listToCommaSeparatedString(jobTypeId ?? []),
      'siteId': listToCommaSeparatedString(siteId ?? []),
      'customerId': listToCommaSeparatedString(customerId ?? []),
      'assetClassId': listToCommaSeparatedString(assetClassId ?? []),
      'tradeId': listToCommaSeparatedString(tradeId ?? []),
      'searchFilter': searchTerm ?? '',
    };
  }

  String listToCommaSeparatedString(List<dynamic> list) {
    return list.join(',');
  }

  FindAllFormRulesRequest copyWith({
    String? searchTerm,
    List<int>? jobTypeId,
    List<int>? siteId,
    List<int>? customerId,
    List<int>? assetClassId,
    List<String>? tradeId,
    int? pageNumber,
    int? pageSize,
  }) {
    return FindAllFormRulesRequest(
      searchTerm: searchTerm ?? this.searchTerm,
      jobTypeId: jobTypeId ?? this.jobTypeId,
      siteId: siteId ?? this.siteId,
      customerId: customerId ?? this.customerId,
      assetClassId: assetClassId ?? this.assetClassId,
      tradeId: tradeId ?? this.tradeId,
      pageNumber: pageNumber ?? this.pageNumber,
      pageSize: pageSize ?? this.pageSize,
    );
  }
}
