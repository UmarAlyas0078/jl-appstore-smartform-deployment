import 'package:direct_sale/data/api/response/invoice_line_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'invoice_detail_response.g.dart';

@JsonSerializable()
class InvoiceDetailResponse {
  @JsonKey(name: 'InvoiceId')
  final String? invoiceId;

  @JsonKey(name: 'TenantId')
  final String? tenantId;

  @JsonKey(name: 'UserId')
  final int? userId;

  @JsonKey(name: 'InvoiceNumber')
  final String? invoiceNumber;

  @JsonKey(name: 'CustomerId')
  final String? customerId;

  @JsonKey(name: 'CustomerName')
  final String? customerName;

  @JsonKey(name: 'CustomerOrderNumber')
  final String? customerOrderNumber;

  @JsonKey(name: 'SiteId')
  final String? siteId;

  @JsonKey(name: 'SiteName')
  final String? siteName;

  @JsonKey(name: 'InvoiceTo')
  final String? invoiceTo;

  @JsonKey(name: 'AccountNumber')
  final String? accountNumber;

  @JsonKey(name: 'DeliveryLocation')
  final String? deliveryLocation;

  @JsonKey(name: 'Description')
  final String? description;

  @JsonKey(name: 'DateRaised')
  final String? dateRaised;

  @JsonKey(name: 'RaisedBy')
  final String? raisedBy;

  @JsonKey(name: 'InvoiceHeader')
  final String? invoiceHeader;

  @JsonKey(name: 'Terms')
  final String? terms;

  @JsonKey(name: 'Notes')
  final String? notes;

  @JsonKey(name: 'TotalExcludeVAT')
  final double? totalExcludeVAT;

  @JsonKey(name: 'Subtotal')
  final double? subtotal;

  @JsonKey(name: 'DiscountAmount')
  final double? discountAmount;

  @JsonKey(name: 'VatAmount')
  final double? vatAmount;

  @JsonKey(name: 'AddressName')
  final String? addressName;

  @JsonKey(name: 'Address1')
  final String? address1;

  @JsonKey(name: 'Address2')
  final String? address2;

  @JsonKey(name: 'Address3')
  final String? address3;

  @JsonKey(name: 'Address4')
  final String? address4;

  @JsonKey(name: 'Postcode')
  final String? postcode;

  @JsonKey(name: 'CustomerAddress1')
  final String? customerAddress1;

  @JsonKey(name: 'CustomerAddress2')
  final String? customerAddress2;

  @JsonKey(name: 'CustomerAddress3')
  final String? customerAddress3;

  @JsonKey(name: 'CustomerAddress4')
  final String? customerAddress4;

  @JsonKey(name: 'CustomerPostcode')
  final String? customerPostcode;

  @JsonKey(name: 'SiteAddress1')
  final String? siteAddress1;

  @JsonKey(name: 'SiteAddress2')
  final String? siteAddress2;

  @JsonKey(name: 'SiteAddress3')
  final String? siteAddress3;

  @JsonKey(name: 'SiteAddress4')
  final String? siteAddress4;

  @JsonKey(name: 'SitePostcode')
  final String? sitePostcode;

  @JsonKey(name: 'CustomerAddress')
  final String? customerAddress;

  @JsonKey(name: 'SiteAddress')
  final String? siteAddress;

  @JsonKey(name: 'InvoiceAddress')
  final String? invoiceAddress;

  @JsonKey(name: 'Lines')
  final List<InvoiceLineResponse>? lines;

  InvoiceDetailResponse({
    required this.invoiceId,
    required this.tenantId,
    required this.userId,
    required this.invoiceNumber,
    required this.customerId,
    required this.customerName,
    required this.customerOrderNumber,
    required this.siteId,
    required this.siteName,
    required this.invoiceTo,
    required this.accountNumber,
    required this.deliveryLocation,
    required this.description,
    required this.dateRaised,
    required this.raisedBy,
    required this.invoiceHeader,
    required this.terms,
    required this.notes,
    required this.totalExcludeVAT,
    required this.subtotal,
    required this.discountAmount,
    required this.vatAmount,
    required this.addressName,
    required this.address1,
    required this.address2,
    required this.address3,
    required this.address4,
    required this.postcode,
    required this.customerAddress1,
    required this.customerAddress2,
    required this.customerAddress3,
    required this.customerAddress4,
    required this.customerPostcode,
    required this.siteAddress1,
    required this.siteAddress2,
    required this.siteAddress3,
    required this.siteAddress4,
    required this.sitePostcode,
    required this.customerAddress,
    required this.siteAddress,
    required this.invoiceAddress,
    required this.lines,
  });

  factory InvoiceDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$InvoiceDetailResponseFromJson(json);

}
