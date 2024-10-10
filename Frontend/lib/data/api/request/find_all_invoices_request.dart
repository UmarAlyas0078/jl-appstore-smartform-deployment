class FindAllInvoicesRequest {
  final int pageNumber;
  final int pageSize;
  final String startDate;
  final String endDate;
  final String? searchTerm;

  FindAllInvoicesRequest({
    required this.pageNumber,
    required this.pageSize,
    required this.startDate,
    required this.endDate,
    this.searchTerm,
  });

  Map<String, dynamic> toQueryParameters() {
    return {
      'PageNumber': pageNumber,
      'PageSize': pageSize,
      'StartDate': startDate,
      'EndDate': endDate,
      'SearchTerm': searchTerm,
    };
  }
}
