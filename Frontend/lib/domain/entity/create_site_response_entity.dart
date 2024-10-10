class CreateSiteResponseEntity {
  final int? id;
  final String? name;
  final String? uniqueId;
  final String? address1;
  final String? address2;
  final String? address3;
  final String? address4;
  final String? postcode;
  final String? telephone;
  final String? contactName;
  final String? contactTelephone;
  final String? contactEmailAddress;
  final int? customerId;
  final String? customerName;
  final String? customerAddress1;
  final String? customerAddress2;
  final String? customerAddress3;
  final String? customerAddress4;
  final String? customerPostcode;
  final int? accountManagerId;
  final String? accountManager;
  final bool? isOrderNumberMandatory;

  CreateSiteResponseEntity({
    this.id,
    this.name,
    this.uniqueId,
    this.address1,
    this.address2,
    this.address3,
    this.address4,
    this.postcode,
    this.telephone,
    this.contactName,
    this.contactTelephone,
    this.contactEmailAddress,
    this.customerId,
    this.customerName,
    this.customerAddress1,
    this.customerAddress2,
    this.customerAddress3,
    this.customerAddress4,
    this.customerPostcode,
    this.accountManagerId,
    this.accountManager,
    this.isOrderNumberMandatory,
  });
}
