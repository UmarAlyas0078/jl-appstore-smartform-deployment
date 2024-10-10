import 'package:direct_sale/data/api/response/invoice_update_address_response.dart';

import '../../domain/entity/invoice_detail_entity.dart';
import '../../domain/entity/invoice_line_entity.dart';
import '../../domain/entity/invoice_update_address_entity.dart';
import '../../domain/entity/invoice_update_version_entity.dart';
import '../../domain/entity/nominal_code_entity.dart';
import '../../domain/entity/nominal_code_update_entity.dart';
import '../api/request/invoice_update_request.dart';
import '../api/response/invoice_detail_response.dart';
import '../api/response/invoice_line_response.dart';
import '../api/response/invoice_update_version_response.dart';
import '../api/response/nominal_code_response.dart';
import '../api/response/nominal_code_update_response.dart';

extension InvoiceDetailMapper on InvoiceDetailResponse {
  InvoiceDetailEntity toEntity() {
    return InvoiceDetailEntity(
      invoiceId: invoiceId,
      tenantId: tenantId,
      userId: userId,
      invoiceNumber: invoiceNumber ?? 'N/A',
      customerId: customerId,
      customerName: customerName,
      customerOrderNumber: customerOrderNumber ?? '',
      siteId: siteId ?? '',
      siteName: siteName ?? '',
      invoiceTo: invoiceTo ?? '',
      accountNumber: accountNumber ?? '',
      deliveryLocation: deliveryLocation ?? '',
      description: description ?? '',
      dateRaised: dateRaised ?? '',
      raisedBy: raisedBy ?? '',
      invoiceHeader: invoiceHeader ?? '',
      terms: terms ?? '',
      notes: notes ?? '',
      totalExcludeVAT: totalExcludeVAT ?? 0.0,
      subtotal: subtotal ?? 0.0,
      discountAmount: discountAmount ?? 0.0,
      vatAmount: vatAmount ?? 0.0,
      addressName: addressName ?? '',
      address1: address1 ?? '',
      address2: address2 ?? '',
      address3: address3 ?? '',
      address4: address4 ?? '',
      postcode: postcode ?? '',
      customerAddress1: customerAddress1 ?? '',
      customerAddress2: customerAddress2 ?? '',
      customerAddress3: customerAddress3 ?? '',
      customerAddress4: customerAddress4 ?? '',
      customerPostcode: customerPostcode ?? '',
      siteAddress1: siteAddress1 ?? '',
      siteAddress2: siteAddress2 ?? '',
      siteAddress3: siteAddress3 ?? '',
      siteAddress4: siteAddress4 ?? '',
      sitePostcode: sitePostcode ?? '',
      invoiceAddress: invoiceAddress ?? '',
      customerAddress: customerAddress ?? '',
      siteAddress: siteAddress ?? '',
      invoiceLines: lines?.map((line) => line.toEntity()).toList(),
    );
  }
}

extension InvoiceLineMapper on InvoiceLineResponse {
  InvoiceLineEntity toEntity() {
    return InvoiceLineEntity(
      invoiceLineId: invoiceLineId,
      id: id,
      tenantId: tenantId,
      userId: userId,
      description: description,
      qty: qty,
      costPerUnit: costPerUnit,
      sellPerUnit: sellPerUnit,
      discountAmount: discountAmount,
      vatRate: vatRate,
      total: total,
      invoiceId: invoiceId,
      deleted: deleted,
      taxCodeId: taxCodeId,
      taxCodeDescription: taxCodeDescription,
      nominalCodeId: nominalCodeId,
      nominalCode: nominalCode,
      nominalCodeDescription: nominalCodeDescription,
    );
  }
}

extension InvoiceUpdateAddressMapper on InvoiceUpdateAddressResponse {
  InvoiceUpdateAddressEntity toEntity() {
    return InvoiceUpdateAddressEntity(
      addressName: addressName,
      address1: address1,
      address2: address2,
      address3: address3,
      address4: address4,
      postcode: postcode,
      createdAt: createdAt,
      updatedAt: updatedAt,
      deleted: deleted,
      version: version.toEntity(),
      uniqueId: uniqueId,
      autoId: autoId,
      tenantId: tenantId,
      invoiceNumber: invoiceNumber,
      userId: userId,
      customerId: customerId,
      customerName: customerName,
      customerOrderNumber: customerOrderNumber,
      customerAddress1: customerAddress1,
      customerAddress2: customerAddress2,
      customerAddress3: customerAddress3,
      customerAddress4: customerAddress4,
      customerPostcode: customerPostcode,
      siteId: siteId,
      siteName: siteName,
      siteAddress1: siteAddress1,
      siteAddress2: siteAddress2,
      siteAddress3: siteAddress3,
      siteAddress4: siteAddress4,
      sitePostcode: sitePostcode,
      invoiceTo: invoiceTo,
      accountNumber: accountNumber,
      deliveryLocation: deliveryLocation,
      description: description,
      dateRaised: dateRaised,
      raisedBy: raisedBy,
      dateDue: dateDue,
      invoiceHeader: invoiceHeader,
      terms: terms,
      notes: notes,
      totalExcludeVAT: totalExcludeVAT,
      subtotal: subtotal,
      discountAmount: discountAmount ?? 0.0,
      vatAmount: vatAmount,
    );
  }
}

extension InvoiewUpdateVersionMapper on InvoiceUpdateVersionResponse {
  InvoiceUpdateVersionEntity toEntity() {
    return InvoiceUpdateVersionEntity(
      type: type,
      data: data,
    );
  }
}

extension InvoiceDetailEntityMapper on InvoiceDetailEntity {
  InvoiceUpdateRequest toInvoiceUpdateRequest() {
    return InvoiceUpdateRequest(
      uniqueId: invoiceId ?? '',
      tenantId: tenantId ?? '',
      accountNumber: accountNumber ?? '',
      address1: address1 ?? '',
      address2: address2 ?? '',
      address3: address3 ?? '',
      address4: address4 ?? '',
      customerOrderNumber: customerOrderNumber ?? '',
      addressName: addressName ?? '',
      customerId: customerId ?? '',
      customerName: customerName ?? '',
      deliveryLocation: deliveryLocation ?? '',
      description: description ?? '',
      discountAmount: discountAmount ?? 0.0,
      invoiceHeader: invoiceHeader ?? '',
      invoiceTo: invoiceTo ?? '',
      notes: notes ?? '',
      raisedBy: raisedBy ?? '',
      dateRaised: dateRaised ?? '',
      siteId: siteId ?? '',
      siteName: siteName ?? '',
      subtotal: subtotal ?? 0.0,
      terms: terms ?? '',
      totalExcludeVAT: totalExcludeVAT ?? 0.0,
      vatAmount: vatAmount ?? 0.0,
      userId: userId ?? 0,
      postcode: postcode ?? '',
      lines: invoiceLines?.map((line) => InvoiceLineRequest(
        uniqueId: line.invoiceLineId ?? '',
        name: line.description ?? '',
        qty: line.qty ?? 0,
        costPerUnit: line.costPerUnit ?? 0.0,
        sellPerUnit: line.sellPerUnit ?? 0.0,
        discountAmount: line.discountAmount ?? 0.0,
        vatRate: line.vatRate ?? 0.0,
        total: line.total ?? 0.0,
        deleted: line.deleted ?? false,
      )).toList() ?? [],
    );
  }
}

extension NominalCodeResponseMapper on NominalCodeResponse {
  NominalCodeEntity toEntity() {
    return NominalCodeEntity(
      id: id,
      code: code,
      description: description,
      nominalCodeType: nominalCodeType,
    );
  }
}

extension NominalCodeUpdateMapper on NominalCodeUpdateResponse {
  NominalCodeUpdateEntity toEntity() {
    return NominalCodeUpdateEntity(
      uniqueId: uniqueId,
      autoId: autoId,
      tenantId: tenantId,
      userId: userId,
      description: description,
      qty: qty,
      costPerUnit: costPerUnit,
      sellPerUnit: sellPerUnit,
      discountAmount: discountAmount,
      discountPercentage: discountPercentage,
      vatRate: vatRate,
      total: total,
      invoiceGuid: invoiceGuid,
      nominalCodeId: nominalCodeId,
      nominalCode: nominalCode,
      nominalCodeDescription: nominalCodeDescription,
      taxCodeId: taxCodeId,
      taxCodeDescription: taxCodeDescription,
      createdAt: createdAt,
      updatedAt: updatedAt,
      deleted: deleted,
      version: version.toEntity(),
    );
  }
}


