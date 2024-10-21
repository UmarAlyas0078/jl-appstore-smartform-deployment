class CompanyFormRequest {
  final String? searchFilter;

  CompanyFormRequest({
    this.searchFilter,
  });

  Map<String, dynamic> toQueryParameters() {
    return {
      'searchFilter': searchFilter,
    };
  }
}
