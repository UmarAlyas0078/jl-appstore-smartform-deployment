// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_invoice_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateInvoiceRequest _$CreateInvoiceRequestFromJson(
        Map<String, dynamic> json) =>
    CreateInvoiceRequest(
      invoiceNumber: json['invoiceNumber'] as String,
      tenantId: json['tenantId'] as String? ?? '',
      accountNumber: json['accountNumber'] as String? ?? '',
      address1: json['address1'] as String? ?? '',
      address2: json['address2'] as String? ?? '',
      address3: json['address3'] as String? ?? '',
      address4: json['address4'] as String? ?? '',
      addressName: json['addressName'] as String? ?? '',
      customerId: json['customerId'] as String? ?? '',
      customerName: json['customerName'] as String? ?? '',
      customerAddress1: json['customerAddress1'] as String? ?? '',
      customerAddress2: json['customerAddress2'] as String? ?? '',
      customerAddress3: json['customerAddress3'] as String? ?? '',
      customerAddress4: json['customerAddress4'] as String? ?? '',
      customerPostcode: json['customerPostcode'] as String? ?? '',
      deliveryLocation: json['deliveryLocation'] as String? ?? '',
      description: json['description'] as String? ?? '',
      discountAmount: (json['discountAmount'] as num?)?.toDouble() ?? 0.0,
      invoiceHeader: json['invoiceHeader'] as String? ?? '',
      invoiceTo: json['invoiceTo'] as String? ?? '',
      notes: json['notes'] as String? ?? '',
      raisedBy: json['raisedBy'] as String? ?? '',
      siteId: json['siteId'] as String? ?? '',
      siteName: json['siteName'] as String? ?? '',
      siteAddress1: json['siteAddress1'] as String? ?? '',
      siteAddress2: json['siteAddress2'] as String? ?? '',
      siteAddress3: json['siteAddress3'] as String? ?? '',
      siteAddress4: json['siteAddress4'] as String? ?? '',
      sitePostcode: json['sitePostcode'] as String? ?? '',
      subtotal: (json['subtotal'] as num?)?.toDouble() ?? 0.0,
      terms: json['terms'] as String? ?? '',
      totalExcludeVAT: (json['totalExcludeVAT'] as num?)?.toDouble() ?? 0.0,
      vatAmount: (json['vatAmount'] as num?)?.toDouble() ?? 0.0,
      postcode: json['postcode'] as String? ?? '',
      userId: (json['userId'] as num?)?.toInt() ?? 0,
      lines: (json['lines'] as List<dynamic>?)
              ?.map(
                  (e) => CreateInvoiceLines.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$CreateInvoiceRequestToJson(
        CreateInvoiceRequest instance) =>
    <String, dynamic>{
      'tenantId': instance.tenantId,
      'invoiceNumber': instance.invoiceNumber,
      'accountNumber': instance.accountNumber,
      'address1': instance.address1,
      'address2': instance.address2,
      'address3': instance.address3,
      'address4': instance.address4,
      'addressName': instance.addressName,
      'customerId': instance.customerId,
      'customerName': instance.customerName,
      'customerAddress1': instance.customerAddress1,
      'customerAddress2': instance.customerAddress2,
      'customerAddress3': instance.customerAddress3,
      'customerAddress4': instance.customerAddress4,
      'customerPostcode': instance.customerPostcode,
      'deliveryLocation': instance.deliveryLocation,
      'description': instance.description,
      'discountAmount': instance.discountAmount,
      'invoiceHeader': instance.invoiceHeader,
      'invoiceTo': instance.invoiceTo,
      'notes': instance.notes,
      'raisedBy': instance.raisedBy,
      'siteId': instance.siteId,
      'siteName': instance.siteName,
      'siteAddress1': instance.siteAddress1,
      'siteAddress2': instance.siteAddress2,
      'siteAddress3': instance.siteAddress3,
      'siteAddress4': instance.siteAddress4,
      'sitePostcode': instance.sitePostcode,
      'subtotal': instance.subtotal,
      'terms': instance.terms,
      'totalExcludeVAT': instance.totalExcludeVAT,
      'vatAmount': instance.vatAmount,
      'postcode': instance.postcode,
      'userId': instance.userId,
      'lines': instance.lines,
    };
