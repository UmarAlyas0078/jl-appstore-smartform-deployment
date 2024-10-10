import 'package:direct_sale/domain/entity/create_site_entity.dart';
import 'package:direct_sale/domain/entity/customer_tags_entity.dart';
import 'package:direct_sale/domain/entity/customer_type_entity.dart';

import '../entity/create_customer_response_entity.dart';
import '../entity/create_site_response_entity.dart';
import '../entity/customer_entity.dart';

abstract class CustomerRepository {
  Future<List<CustomerEntity?>> getCustomers(String searchTerm);

  Future<List<CustomerTypeEntity>?> getCustomerTypes();

  Future<List<CustomerTypeEntity>?> getSellingRates();

  Future<List<CustomerTypeEntity>?> getAccountManagers();

  Future<List<CustomerTypeEntity>?> getAreas();

  Future<List<CustomerTagsEntity>?> getCustomerTags();

  Future<List<CustomerTagsEntity>?> getSiteTags();

  Future<CreateSiteResponseEntity> createSite(CreateSiteEntity createSiteEntity);

  Future<CreateCustomerResponseEntity> createCustomer(CreateSiteEntity createSiteEntity);
}
