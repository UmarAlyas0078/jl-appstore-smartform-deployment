import 'package:direct_sale/domain/entity/invoice_lines_entity.dart';

class AllInvoiceEntity {
  final String? invoiceId;
  final String? tenantId;
  final int? userId;
  final String? invoiceNumber;
  final String? customerId;
  final String? customerName;
  final String? customerOrderNumber;
  final String? siteId;
  final String? siteName;
  final String? invoiceTo;
  final String? accountNumber;
  final String? deliveryLocation;
  final String? description;
  final DateTime? dateRaised;
  final String? raisedBy;
  final String? invoiceHeader;
  final String? terms;
  final String? notes;
  final double? totalExcludeVAT;
  final double? subtotal;
  final double? discountAmount;
  final double? vatAmount;
  final String? addressName;
  final String? address1;
  final String? address2;
  final String? address3;
  final String? address4;
  final String? postcode;
  final String? customerAddress1;
  final String? customerAddress2;
  final String? customerAddress3;
  final String? customerAddress4;
  final String? customerPostcode;
  final String? siteAddress1;
  final String? siteAddress2;
  final String? siteAddress3;
  final String? siteAddress4;
  final String? sitePostcode;
  final List<InvoiceLinesEntity>? lines;
  final String? customerAddress;
  final String? siteAddress;
  final String? invoiceAddress;

  AllInvoiceEntity({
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
    required this.lines,
    required this.customerAddress,
    required this.siteAddress,
    required this.invoiceAddress,
  });

  Map<String, dynamic> toJson() => <String, dynamic>{
        'InvoiceNumber': invoiceNumber,
        'CustomerName': customerName,
        'SiteName': siteName,
        'InvoiceTo': invoiceTo,
        'DateRaised': dateRaised?.toIso8601String(),
        'DiscountAmount': discountAmount,
        'VatAmount': vatAmount,
      };

  double getTotalIncludingVAT() {
    double total = (totalExcludeVAT ?? 0.0) + (vatAmount ?? 0.0);
    return total;
  }
}

class AllInvoicePagingEntity {
  final List<AllInvoiceEntity> allInvoiceEntity;
  final int totalInvoices;

  AllInvoicePagingEntity({
    required this.allInvoiceEntity,
    required this.totalInvoices,
  });
}
