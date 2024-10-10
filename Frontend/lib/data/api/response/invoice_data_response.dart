import 'package:json_annotation/json_annotation.dart';

part 'invoice_data_response.g.dart'; // This file will be generated

@JsonSerializable()
class InvoiceDataResponse {
  @JsonKey(name: 'accountNumber')
  final String accountNumber;

  @JsonKey(name: 'address1')
  final String address1;

  @JsonKey(name: 'address2')
  final String address2;

  @JsonKey(name: 'address3')
  final String address3;

  @JsonKey(name: 'address4')
  final String address4;

  @JsonKey(name: 'addressName')
  final String addressName;

  @JsonKey(name: 'customerId')
  final String customerId;

  @JsonKey(name: 'customerName')
  final String customerName;

  @JsonKey(name: 'customerAddress1')
  final String customerAddress1;

  @JsonKey(name: 'customerAddress2')
  final String customerAddress2;

  @JsonKey(name: 'customerAddress3')
  final String customerAddress3;

  @JsonKey(name: 'customerAddress4')
  final String customerAddress4;

  @JsonKey(name: 'customerPostcode')
  final String customerPostcode;

  @JsonKey(name: 'dateRaised')
  final DateTime dateRaised;

  @JsonKey(name: 'deliveryLocation')
  final String deliveryLocation;

  @JsonKey(name: 'description')
  final String description;

  @JsonKey(name: 'discountAmount')
  final double discountAmount;

  @JsonKey(name: 'invoiceHeader')
  final String invoiceHeader;

  @JsonKey(name: 'invoiceTo')
  final String invoiceTo;

  @JsonKey(name: 'notes')
  final String notes;

  @JsonKey(name: 'raisedBy')
  final String raisedBy;

  @JsonKey(name: 'siteId')
  final String siteId;

  @JsonKey(name: 'siteName')
  final String siteName;

  @JsonKey(name: 'siteAddress1')
  final String siteAddress1;

  @JsonKey(name: 'siteAddress2')
  final String siteAddress2;

  @JsonKey(name: 'siteAddress3')
  final String siteAddress3;

  @JsonKey(name: 'siteAddress4')
  final String siteAddress4;

  @JsonKey(name: 'sitePostcode')
  final String sitePostcode;

  @JsonKey(name: 'subtotal')
  final double subtotal;

  @JsonKey(name: 'terms')
  final String terms;

  @JsonKey(name: 'totalExcludeVAT')
  final double totalExcludeVAT;

  @JsonKey(name: 'vatAmount')
  final double vatAmount;

  @JsonKey(name: 'uniqueId')
  final String uniqueId;

  @JsonKey(name: 'tenantId')
  final String tenantId;

  @JsonKey(name: 'userId')
  final String userId;

  @JsonKey(name: 'postcode')
  final String postcode;

  @JsonKey(name: 'createdAt')
  final DateTime createdAt;

  @JsonKey(name: 'updatedAt')
  final DateTime updatedAt;

  @JsonKey(name: 'deleted')
  final bool deleted;

  @JsonKey(name: 'invoiceNumber')
  final String invoiceNumber;

  @JsonKey(name: 'version')
  final int? version;

  @JsonKey(name: 'autoId')
  final int autoId;

  InvoiceDataResponse({
    required this.accountNumber,
    required this.address1,
    required this.address2,
    required this.address3,
    required this.address4,
    required this.addressName,
    required this.customerId,
    required this.customerName,
    required this.customerAddress1,
    required this.customerAddress2,
    required this.customerAddress3,
    required this.customerAddress4,
    required this.customerPostcode,
    required this.dateRaised,
    required this.deliveryLocation,
    required this.description,
    required this.discountAmount,
    required this.invoiceHeader,
    required this.invoiceTo,
    required this.notes,
    required this.raisedBy,
    required this.siteId,
    required this.siteName,
    required this.siteAddress1,
    required this.siteAddress2,
    required this.siteAddress3,
    required this.siteAddress4,
    required this.sitePostcode,
    required this.subtotal,
    required this.terms,
    required this.totalExcludeVAT,
    required this.vatAmount,
    required this.uniqueId,
    required this.tenantId,
    required this.userId,
    required this.postcode,
    required this.createdAt,
    required this.updatedAt,
    required this.deleted,
    required this.invoiceNumber,
    this.version,
    required this.autoId,
  });

  factory InvoiceDataResponse.fromJson(Map<String, dynamic> json) =>
      _$InvoiceDataResponseFromJson(json);

  Map<String, dynamic> toJson() => _$InvoiceDataResponseToJson(this);
}
