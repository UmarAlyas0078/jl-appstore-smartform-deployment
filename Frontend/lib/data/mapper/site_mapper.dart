import 'package:direct_sale/data/api/response/search_site_response.dart';

import '../../domain/entity/site_entity.dart';


class SiteMapper {
  static SiteEntity fromSiteResponse({
    required SearchSiteResponse response,
  }) {
    return SiteEntity(
      id: response.id,
      name: response.name,
      contact: response.contact,
      telephone: response.telephone,
      isOrderNumberMandatory: response.isOrderNumberMandatory,
      customerAutoId: response.customerAutoId,
      customerId: response.customerId,
      customerStringId: response.customerStringId,
      customer: response.customer,
      emailAddress: response.emailAddress,
      impactJobPriority: response.impactJobPriority,
      fcLibraryId: response.fcLibraryId,
      priorityId: response.priorityId,
      priorityStringId: response.priorityStringId,
      priorityDescription: response.priorityDescription,
      customerPriorityId: response.customerPriorityId,
      accountManagerId: response.accountManagerId,
      accountManagerName: response.accountManagerName,
      customerPriorityStringId: response.customerPriorityStringId,
      customerPriorityDescription: response.customerPriorityDescription,
      address1: response.address1,
      address2: response.address2,
      address3: response.address3,
      address4: response.address4,
      postCode: response.postCode,
      description: response.description,
      jobOrderNumberMandatory: response.jobOrderNumberMandatory,
    );
  }
}
