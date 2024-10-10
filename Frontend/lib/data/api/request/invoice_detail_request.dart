class InvoiceDetailRequest {
  InvoiceDetailRequest({
    required this.searchTerm,
  });

  final String searchTerm;

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['searchTerm'] = searchTerm;
    return data;
  }
}
