class GetCompanyFormRequest {
  final String? searchFilter;

  GetCompanyFormRequest({
    this.searchFilter,
  });

  Map<String, dynamic> toQueryParameters() {
    return {
      'searchFilter': searchFilter,
    };
  }
}
