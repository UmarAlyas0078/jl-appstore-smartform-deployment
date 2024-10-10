import 'package:json_annotation/json_annotation.dart';

import 'invoice_update_version_response.dart';

part 'invoice_update_address_response.g.dart';

@JsonSerializable()
class InvoiceUpdateAddressResponse {
  @JsonKey(name: 'uniqueId')
  final String uniqueId;

  @JsonKey(name: 'autoId')
  final int autoId;

  @JsonKey(name: 'tenantId')
  final String tenantId;

  @JsonKey(name: 'invoiceNumber')
  final String invoiceNumber;

  @JsonKey(name: 'userId')
  final int userId;

  @JsonKey(name: 'customerId')
  final String customerId;

  @JsonKey(name: 'customerName')
  final String customerName;

  @JsonKey(name: 'customerOrderNumber')
  final String? customerOrderNumber;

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

  @JsonKey(name: 'invoiceTo')
  final String invoiceTo;

  @JsonKey(name: 'accountNumber')
  final String accountNumber;

  @JsonKey(name: 'deliveryLocation')
  final String deliveryLocation;

  @JsonKey(name: 'description')
  final String description;

  @JsonKey(name: 'dateRaised')
  final String dateRaised;

  @JsonKey(name: 'raisedBy')
  final String raisedBy;

  @JsonKey(name: 'dateDue')
  final DateTime? dateDue;

  @JsonKey(name: 'invoiceHeader')
  final String invoiceHeader;

  @JsonKey(name: 'terms')
  final String terms;

  @JsonKey(name: 'notes')
  final String notes;

  @JsonKey(name: 'totalExcludeVAT')
  final double totalExcludeVAT;

  @JsonKey(name: 'subtotal')
  final double subtotal;

  @JsonKey(name: 'discountAmount')
  final double? discountAmount;

  @JsonKey(name: 'discountPercentage')
  final double? discountPercentage;

  @JsonKey(name: 'vatAmount')
  final double vatAmount;

  @JsonKey(name: 'addressName')
  final String addressName;

  @JsonKey(name: 'address1')
  final String address1;

  @JsonKey(name: 'address2')
  final String address2;

  @JsonKey(name: 'address3')
  final String address3;

  @JsonKey(name: 'address4')
  final String address4;

  @JsonKey(name: 'postcode')
  final String postcode;

  @JsonKey(name: 'createdAt')
  final DateTime createdAt;

  @JsonKey(name: 'updatedAt')
  final DateTime updatedAt;

  @JsonKey(name: 'deleted')
  final bool deleted;

  @JsonKey(name: 'version')
  final InvoiceUpdateVersionResponse version;

  InvoiceUpdateAddressResponse({
    required this.uniqueId,
    required this.autoId,
    required this.tenantId,
    required this.invoiceNumber,
    required this.userId,
    required this.customerId,
    required this.customerName,
    required this.customerOrderNumber,
    required this.customerAddress1,
    required this.customerAddress2,
    required this.customerAddress3,
    required this.customerAddress4,
    required this.customerPostcode,
    required this.siteId,
    required this.siteName,
    required this.siteAddress1,
    required this.siteAddress2,
    required this.siteAddress3,
    required this.siteAddress4,
    required this.sitePostcode,
    required this.invoiceTo,
    required this.accountNumber,
    required this.deliveryLocation,
    required this.description,
    required this.dateRaised,
    required this.raisedBy,
    required this.dateDue,
    required this.invoiceHeader,
    required this.terms,
    required this.notes,
    required this.totalExcludeVAT,
    required this.subtotal,
    required this.discountAmount,
    required this.discountPercentage,
    required this.vatAmount,
    required this.addressName,
    required this.address1,
    required this.address2,
    required this.address3,
    required this.address4,
    required this.postcode,
    required this.createdAt,
    required this.updatedAt,
    required this.deleted,
    required this.version,
  });

  factory InvoiceUpdateAddressResponse.fromJson(Map<String, dynamic> json) =>
      _$InvoiceUpdateAddressResponseFromJson(json);

}
