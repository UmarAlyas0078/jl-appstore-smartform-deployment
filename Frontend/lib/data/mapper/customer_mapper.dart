import 'package:smart_form_deployment/data/api/response/customer_response.dart';
import 'package:smart_form_deployment/domain/entity/customer_entity.dart';

class CustomerMapper {
  static CustomerEntity toCustomerEntity(CustomerResponse response) {
    return CustomerEntity(
      id: response.id,
      name: response.name,
      uniqueId: response.uniqueId,
    );
  }
}
