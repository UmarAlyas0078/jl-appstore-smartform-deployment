import 'package:smart_form_deployment/domain/entity/customer_entity.dart';

abstract class CustomerRepository {
  Future<List<CustomerEntity>> getCustomerList(String searchFilter, String siteId);
}
