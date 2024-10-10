import 'package:json_annotation/json_annotation.dart';

part 'invoice_update_request.g.dart';

@JsonSerializable(explicitToJson: true)
class InvoiceUpdateRequest {
  InvoiceUpdateRequest({
    required this.uniqueId,
    required this.tenantId,
    required this.accountNumber,
    required this.customerId,
    required this.address1,
    required this.address2,
    required this.address3,
    required this.address4,
    required this.postcode,
    required this.addressName,
    required this.lines,
    required this.invoiceHeader,
    required this.invoiceTo,
    required this.notes,
    required this.raisedBy,
    required this.dateRaised,
    required this.siteId,
    required this.siteName,
    required this.subtotal,
    required this.description,
    required this.discountAmount,
    required this.totalExcludeVAT,
    required this.vatAmount,
    required this.userId,
    required this.deliveryLocation,
    required this.terms,
    required this.customerName,
    required this.customerOrderNumber,
  });

  final String uniqueId;
  final String tenantId;
  final String accountNumber;
  final String address1;
  final String address2;
  final String address3;
  final String address4;
  final String addressName;
  final String customerId;
  final String customerName;
  final String deliveryLocation;
  final String customerOrderNumber;
  final String description;
  final double discountAmount;
  final String invoiceHeader;
  final String invoiceTo;
  final String notes;
  final String raisedBy;
  final String dateRaised;
  final String siteId;
  final String siteName;
  final double subtotal;
  final String terms;
  final double totalExcludeVAT;
  final double vatAmount;
  final int userId;
  final String postcode;
  final List<InvoiceLineRequest> lines;

  // Add these factory and method declarations
  factory InvoiceUpdateRequest.fromJson(Map<String, dynamic> json) =>
      _$InvoiceUpdateRequestFromJson(json);

  // Generated toJson method
  Map<String, dynamic> toJson() => _$InvoiceUpdateRequestToJson(this);
}

@JsonSerializable()
class InvoiceLineRequest {
  final String uniqueId;
  final String name;
  final int qty;
  final double costPerUnit;
  final double sellPerUnit;
  final double discountAmount;
  final double vatRate;
  final double total;
  final bool deleted;

  InvoiceLineRequest({
    required this.uniqueId,
    required this.name,
    required this.qty,
    required this.costPerUnit,
    required this.sellPerUnit,
    required this.discountAmount,
    required this.vatRate,
    required this.total,
    required this.deleted,
  });

  // Add these factory and method declarations
  factory InvoiceLineRequest.fromJson(Map<String, dynamic> json) =>
      _$InvoiceLineRequestFromJson(json);

  // Generated toJson method
  Map<String, dynamic> toJson() => _$InvoiceLineRequestToJson(this);
}
