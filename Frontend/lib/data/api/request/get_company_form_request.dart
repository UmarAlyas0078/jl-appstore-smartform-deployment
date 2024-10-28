class BasePagingRequest {
  final String? searchFilter;
  final int pageIndex;
  final int pageSize;

  BasePagingRequest({
    this.searchFilter,
    required this.pageIndex,
    required this.pageSize,
  });

  Map<String, dynamic> toQueryParameters() {
    return {
      'searchFilter': searchFilter,
      'pageIndex': pageIndex,
      'pageSize': pageSize,
    };
  }
}
