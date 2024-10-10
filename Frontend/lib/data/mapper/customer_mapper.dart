import 'package:direct_sale/data/api/request/create_site_request.dart';
import 'package:direct_sale/data/api/response/create_site_response.dart';
import 'package:direct_sale/data/api/response/customer_tags_response.dart';
import 'package:direct_sale/domain/entity/create_site_entity.dart';
import 'package:direct_sale/domain/entity/create_site_response_entity.dart';
import 'package:direct_sale/domain/entity/customer_tags_entity.dart';
import 'package:direct_sale/domain/entity/customer_type_entity.dart';

import '../../domain/entity/create_customer_response_entity.dart';
import '../../domain/entity/customer_entity.dart';
import '../api/response/create_customer_response.dart';
import '../api/response/customer_type_response.dart';
import '../api/response/search_customer_response.dart';

class CustomerMapper {
  static CustomerEntity fromSearchCustomerResponse({
    required SearchCustomerResponse response,
  }) {
    return CustomerEntity(
      id: response.id,
      customerId: response.stringId,
      customerName: response.name,
      address1: response.address1,
      address2: response.address2,
      address3: response.address3,
      address4: response.address4,
      postCode: response.postCode,
      contact: response.contact,
      emailAddress: response.emailAddress,
      telephone: response.telephone,
      accountManagerId: response.accountManagerId,
      accountManagerName: response.accountManagerName,
      jobOrderNumberMandatory: response.isOrderNumberMandatory,
      fcLibraryId: response.fcLibraryId,
      impactJobPriority: response.impactJobPriority,
    );
  }

  static CustomerTypeEntity fromCustomerTypeResponse({
    required CustomerTypeResponse response,
  }) {
    return CustomerTypeEntity(
      uniqueId: response.uniqueId ?? '',
      id: response.id ?? 0,
      stringId: response.stringId ?? '',
      description: response.description ?? '',
      displayOrder: response.displayOrder ?? 0,
      isDefault: response.isDefault ?? false,
      isOpen: response.isOpen ?? false,
    );
  }

  static CustomerTagsEntity fromCustomerTagsResponse({
    required CustomerTagsResponse response,
  }) {
    return CustomerTagsEntity(
      title: response.title ?? '',
      id: response.id ?? '',
      tagId: response.tagId ?? '',
      tagAssociationsStr: response.tagAssociationsStr ?? '',
    );
  }

  static CreateSiteResponseEntity fromCreateSiteResponse({
    required CreateSiteResponse response,
  }) {
    return CreateSiteResponseEntity(
      id: response.id,
      name: response.name,
      uniqueId: response.uniqueId,
      address1: response.address1,
      address2: response.address2,
      address3: response.address3,
      address4: response.address4,
      postcode: response.postcode,
      telephone: response.telephone,
      contactName: response.contactName,
      contactTelephone: response.contactTelephone,
      contactEmailAddress: response.contactEmailAddress,
      customerId: response.customerId,
      customerName: response.customerName,
      customerAddress1: response.customerAddress1,
      customerAddress2: response.customerAddress2,
      customerAddress3: response.customerAddress3,
      customerAddress4: response.customerAddress4,
      customerPostcode: response.customerPostcode,
      accountManagerId: response.accountManagerId,
      accountManager: response.accountManager,
      isOrderNumberMandatory: response.isOrderNumberMandatory,
    );
  }


  static CreateCustomerResponseEntity fromCreateCustomerResponse({
    required CreateCustomerResponse response,
  }) {
    return CreateCustomerResponseEntity(
      customerId: response.customerId,
      customerUniqueId: response.customerUniqueId,
      customerStringId: response.customerStringId,
      customerName: response.customerName,
      customerAddress1: response.customerAddress1,
      customerAddress2: response.customerAddress2,
      customerAddress3: response.customerAddress3,
      customerAddress4: response.customerAddress4,
      customerPostcode: response.customerPostcode,
      customerTelephone: response.customerTelephone,
      customerContactTelephone: response.customerContactTelephone,
      customerContactName: response.customerContactName,
      customerEmailAddress: response.customerEmailAddress,
      accountManagerId: response.accountManagerId,
      siteId: response.siteId,
      siteName: response.siteName,
      siteAddress1: response.siteAddress1,
      siteAddress2: response.siteAddress2,
      siteAddress3: response.siteAddress3,
      siteAddress4: response.siteAddress4,
      sitePostcode: response.sitePostcode,
      siteContactName: response.siteContactName,
      siteTelephone: response.siteTelephone,
      siteEmailAddress: response.siteEmailAddress,
    );
  }

  static CreateSiteRequest toRequest({
    required CreateSiteEntity entity,
  }) {
    return CreateSiteRequest(
      customerId: entity.customerId,
      userId: entity.userId,
      latitude: entity.latitude,
      longitude: entity.longitude,
      name: entity.name,
      areaId: entity.areaId,
      address1: entity.address1,
      address2: entity.address2,
      address3: entity.address3,
      address4: entity.address4,
      postcode: entity.postcode,
      telephone: entity.telephone,
      contactFirstName: entity.contactFirstName,
      contactLastName: entity.contactLastName,
      contactPosition: entity.contactPosition,
      contactEmail: entity.contactEmail,
      contactTelephone: entity.contactTelephone,
      customReference: entity.customReference,
      tagIds: entity.tagIds,
      sellingRateId: entity.sellingRateId,
      autoGenerateSiteIsEnabled: entity.autoGenerateSiteIsEnabled,
      accountNumber: entity.accountNumber,
      accountManagerId: entity.accountManagerId,
    );
  }
}
