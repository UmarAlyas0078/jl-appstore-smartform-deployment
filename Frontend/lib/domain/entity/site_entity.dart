import 'create_customer_response_entity.dart';

class SiteEntity {
  final int? id;
  final String? name;
  final String? contact;
  final String? telephone;
  final bool? isOrderNumberMandatory;
  final int? customerAutoId;
  final String? customerId;
  final String? customerStringId;
  final String? customer;
  final String? emailAddress;
  final bool? impactJobPriority;
  final int? fcLibraryId;
  final int? priorityId;
  final String? priorityStringId;
  final String? priorityDescription;
  final int? customerPriorityId;
  final int? accountManagerId;
  final String? accountManagerName;
  final String? customerPriorityStringId;
  final String? customerPriorityDescription;
  final String? address1;
  final String? address2;
  final String? address3;
  final String? address4;
  final String? postCode;
  final String? description;
  final bool? jobOrderNumberMandatory;

  SiteEntity({
    this.id,
    this.name,
    this.contact,
    this.telephone,
    this.isOrderNumberMandatory,
    this.customerAutoId,
    this.customerId,
    this.customerStringId,
    this.customer,
    this.emailAddress,
    this.impactJobPriority,
    this.fcLibraryId,
    this.priorityId,
    this.priorityStringId,
    this.priorityDescription,
    this.customerPriorityId,
    this.accountManagerId,
    this.accountManagerName,
    this.customerPriorityStringId,
    this.customerPriorityDescription,
    this.address1,
    this.address2,
    this.address3,
    this.address4,
    this.postCode,
    this.description,
    this.jobOrderNumberMandatory,
  });


  factory SiteEntity.fromCreateCustomerResponse(CreateCustomerResponseEntity entity) {
    return SiteEntity(
      id: entity.siteId,
      name: entity.siteName,
      address1: entity.siteAddress1,
      address2: entity.siteAddress2,
      address3: entity.siteAddress3,
      address4: entity.siteAddress4,
      postCode: entity.sitePostcode,
      customer: entity.customerName,
      emailAddress: entity.siteEmailAddress,
      telephone: entity.siteTelephone,
      contact: entity.siteContactName,
      customerStringId: entity.customerStringId,
      customerId: entity.customerId.toString(),
      accountManagerId: entity.accountManagerId,
    );
  }

}
