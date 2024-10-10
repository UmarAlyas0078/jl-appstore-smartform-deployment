// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_update_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InvoiceUpdateRequest _$InvoiceUpdateRequestFromJson(
        Map<String, dynamic> json) =>
    InvoiceUpdateRequest(
      uniqueId: json['uniqueId'] as String,
      tenantId: json['tenantId'] as String,
      accountNumber: json['accountNumber'] as String,
      customerId: json['customerId'] as String,
      address1: json['address1'] as String,
      address2: json['address2'] as String,
      address3: json['address3'] as String,
      address4: json['address4'] as String,
      postcode: json['postcode'] as String,
      addressName: json['addressName'] as String,
      lines: (json['lines'] as List<dynamic>)
          .map((e) => InvoiceLineRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
      invoiceHeader: json['invoiceHeader'] as String,
      invoiceTo: json['invoiceTo'] as String,
      notes: json['notes'] as String,
      raisedBy: json['raisedBy'] as String,
      dateRaised: json['dateRaised'] as String,
      siteId: json['siteId'] as String,
      siteName: json['siteName'] as String,
      subtotal: (json['subtotal'] as num).toDouble(),
      description: json['description'] as String,
      discountAmount: (json['discountAmount'] as num).toDouble(),
      totalExcludeVAT: (json['totalExcludeVAT'] as num).toDouble(),
      vatAmount: (json['vatAmount'] as num).toDouble(),
      userId: (json['userId'] as num).toInt(),
      deliveryLocation: json['deliveryLocation'] as String,
      terms: json['terms'] as String,
      customerName: json['customerName'] as String,
      customerOrderNumber: json['customerOrderNumber'] as String,
    );

Map<String, dynamic> _$InvoiceUpdateRequestToJson(
        InvoiceUpdateRequest instance) =>
    <String, dynamic>{
      'uniqueId': instance.uniqueId,
      'tenantId': instance.tenantId,
      'accountNumber': instance.accountNumber,
      'address1': instance.address1,
      'address2': instance.address2,
      'address3': instance.address3,
      'address4': instance.address4,
      'addressName': instance.addressName,
      'customerId': instance.customerId,
      'customerName': instance.customerName,
      'deliveryLocation': instance.deliveryLocation,
      'customerOrderNumber': instance.customerOrderNumber,
      'description': instance.description,
      'discountAmount': instance.discountAmount,
      'invoiceHeader': instance.invoiceHeader,
      'invoiceTo': instance.invoiceTo,
      'notes': instance.notes,
      'raisedBy': instance.raisedBy,
      'dateRaised': instance.dateRaised,
      'siteId': instance.siteId,
      'siteName': instance.siteName,
      'subtotal': instance.subtotal,
      'terms': instance.terms,
      'totalExcludeVAT': instance.totalExcludeVAT,
      'vatAmount': instance.vatAmount,
      'userId': instance.userId,
      'postcode': instance.postcode,
      'lines': instance.lines.map((e) => e.toJson()).toList(),
    };

InvoiceLineRequest _$InvoiceLineRequestFromJson(Map<String, dynamic> json) =>
    InvoiceLineRequest(
      uniqueId: json['uniqueId'] as String,
      name: json['name'] as String,
      qty: (json['qty'] as num).toInt(),
      costPerUnit: (json['costPerUnit'] as num).toDouble(),
      sellPerUnit: (json['sellPerUnit'] as num).toDouble(),
      discountAmount: (json['discountAmount'] as num).toDouble(),
      vatRate: (json['vatRate'] as num).toDouble(),
      total: (json['total'] as num).toDouble(),
      deleted: json['deleted'] as bool,
    );

Map<String, dynamic> _$InvoiceLineRequestToJson(InvoiceLineRequest instance) =>
    <String, dynamic>{
      'uniqueId': instance.uniqueId,
      'name': instance.name,
      'qty': instance.qty,
      'costPerUnit': instance.costPerUnit,
      'sellPerUnit': instance.sellPerUnit,
      'discountAmount': instance.discountAmount,
      'vatRate': instance.vatRate,
      'total': instance.total,
      'deleted': instance.deleted,
    };
