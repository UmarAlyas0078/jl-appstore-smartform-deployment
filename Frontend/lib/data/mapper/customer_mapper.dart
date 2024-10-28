import 'package:smart_form_deployment/domain/entity/customer_entity.dart';

import '../api/response/search_customer_response.dart';

class CustomerMapper {
  static CustomerEntity toCustomerEntity(SearchCustomerResponse response) {
    return CustomerEntity(
      id: response.id ?? 0,
      name: response.name ?? '',
      uniqueId: response.uniqueId ?? '',
    );
  }
}
