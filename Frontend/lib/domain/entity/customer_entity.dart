class CustomerEntity {
  final int? id;
  final String? customerId;
  final String? customerName;
  final String? address1;
  final String? address2;
  final String? address3;
  final String? address4;
  final String? postCode;
  final String? contact;
  final String? emailAddress;
  final String? telephone;
  final int? accountManagerId;
  final String? accountManagerName;
  final bool? jobOrderNumberMandatory;
  final int? fcLibraryId;
  final bool? impactJobPriority;

  CustomerEntity({
    this.id,
    this.customerId,
    this.customerName,
    this.address1,
    this.address2,
    this.address3,
    this.address4,
    this.postCode,
    this.contact,
    this.emailAddress,
    this.telephone,
    this.accountManagerId,
    this.accountManagerName,
    this.jobOrderNumberMandatory,
    this.fcLibraryId,
    this.impactJobPriority,
  });
}
