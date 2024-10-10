// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'find_all_invoices_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FindAllInvoicesResponse _$FindAllInvoicesResponseFromJson(
        Map<String, dynamic> json) =>
    FindAllInvoicesResponse(
      invoiceId: json['InvoiceId'] as String?,
      tenantId: json['TenantId'] as String?,
      userId: (json['UserId'] as num?)?.toInt(),
      invoiceNumber: json['InvoiceNumber'] as String?,
      customerId: json['CustomerId'] as String?,
      customerName: json['CustomerName'] as String?,
      customerOrderNumber: json['CustomerOrerNumber'] as String?,
      siteId: json['SiteId'] as String?,
      siteName: json['SiteName'] as String?,
      invoiceTo: json['InvoiceTo'] as String?,
      accountNumber: json['AccountNumber'] as String?,
      deliveryLocation: json['DeliveryLocation'] as String?,
      description: json['Description'] as String?,
      dateRaised: json['DateRaised'] == null
          ? null
          : DateTime.parse(json['DateRaised'] as String),
      raisedBy: json['RaisedBy'] as String?,
      invoiceHeader: json['InvoiceHeader'] as String?,
      terms: json['Terms'] as String?,
      notes: json['Notes'] as String?,
      totalExcludeVAT: (json['TotalExcludeVAT'] as num?)?.toDouble(),
      subtotal: (json['Subtotal'] as num?)?.toDouble(),
      discountAmount: (json['DiscountAmount'] as num?)?.toDouble(),
      vatAmount: (json['VatAmount'] as num?)?.toDouble(),
      addressName: json['AddressName'] as String?,
      address1: json['Address1'] as String?,
      address2: json['Address2'] as String?,
      address3: json['Address3'] as String?,
      address4: json['Address4'] as String?,
      postcode: json['Postcode'] as String?,
      customerAddress1: json['CustomerAddress1'] as String?,
      customerAddress2: json['CustomerAddress2'] as String?,
      customerAddress3: json['CustomerAddress3'] as String?,
      customerAddress4: json['CustomerAddress4'] as String?,
      customerPostcode: json['CustomerPostcode'] as String?,
      siteAddress1: json['SiteAddress1'] as String?,
      siteAddress2: json['SiteAddress2'] as String?,
      siteAddress3: json['SiteAddress3'] as String?,
      siteAddress4: json['SiteAddress4'] as String?,
      sitePostcode: json['SitePostcode'] as String?,
      lines: (json['Lines'] as List<dynamic>?)
          ?.map((e) => InvoiceLines.fromJson(e as Map<String, dynamic>))
          .toList(),
      customerAddress: json['CustomerAddress'] as String?,
      siteAddress: json['SiteAddress'] as String?,
      invoiceAddress: json['InvoiceAddress'] as String?,
    );

Map<String, dynamic> _$FindAllInvoicesResponseToJson(
        FindAllInvoicesResponse instance) =>
    <String, dynamic>{
      'InvoiceId': instance.invoiceId,
      'TenantId': instance.tenantId,
      'UserId': instance.userId,
      'InvoiceNumber': instance.invoiceNumber,
      'CustomerId': instance.customerId,
      'CustomerName': instance.customerName,
      'CustomerOrerNumber': instance.customerOrderNumber,
      'SiteId': instance.siteId,
      'SiteName': instance.siteName,
      'InvoiceTo': instance.invoiceTo,
      'AccountNumber': instance.accountNumber,
      'DeliveryLocation': instance.deliveryLocation,
      'Description': instance.description,
      'DateRaised': instance.dateRaised?.toIso8601String(),
      'RaisedBy': instance.raisedBy,
      'InvoiceHeader': instance.invoiceHeader,
      'Terms': instance.terms,
      'Notes': instance.notes,
      'TotalExcludeVAT': instance.totalExcludeVAT,
      'Subtotal': instance.subtotal,
      'DiscountAmount': instance.discountAmount,
      'VatAmount': instance.vatAmount,
      'AddressName': instance.addressName,
      'Address1': instance.address1,
      'Address2': instance.address2,
      'Address3': instance.address3,
      'Address4': instance.address4,
      'Postcode': instance.postcode,
      'CustomerAddress1': instance.customerAddress1,
      'CustomerAddress2': instance.customerAddress2,
      'CustomerAddress3': instance.customerAddress3,
      'CustomerAddress4': instance.customerAddress4,
      'CustomerPostcode': instance.customerPostcode,
      'SiteAddress1': instance.siteAddress1,
      'SiteAddress2': instance.siteAddress2,
      'SiteAddress3': instance.siteAddress3,
      'SiteAddress4': instance.siteAddress4,
      'SitePostcode': instance.sitePostcode,
      'Lines': instance.lines,
      'CustomerAddress': instance.customerAddress,
      'SiteAddress': instance.siteAddress,
      'InvoiceAddress': instance.invoiceAddress,
    };
