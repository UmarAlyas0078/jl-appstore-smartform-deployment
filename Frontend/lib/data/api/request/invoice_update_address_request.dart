class InvoiceUpdateAddressRequest {
  InvoiceUpdateAddressRequest({
    required this.address1,
    required this.address2,
    required this.address3,
    required this.address4,
    required this.postcode,
    required this.addressName,
    required this.invoiceId,
  });

  final String address1;
  final String address2;
  final String address3;
  final String address4;
  final String postcode;
  final String addressName;
  final String invoiceId;

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['address1'] = address1;
    data['address2'] = address2;
    data['address3'] = address3;
    data['address4'] = address4;
    data['postcode'] = postcode;
    data['addressName'] = addressName;
    return data;
  }
}
