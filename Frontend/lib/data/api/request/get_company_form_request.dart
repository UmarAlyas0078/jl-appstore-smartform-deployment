class GetCompanyFormRequest {
  final String? searchFilter;
  final int pageIndex;
  final int pageSize;

  GetCompanyFormRequest({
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
