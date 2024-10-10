import 'package:direct_sale/data/api/request/create_site_request.dart';
import 'package:direct_sale/data/mapper/customer_mapper.dart';
import 'package:direct_sale/domain/entity/create_site_entity.dart';
import 'package:direct_sale/domain/entity/create_site_response_entity.dart';
import 'package:direct_sale/domain/entity/customer_tags_entity.dart';

import '../../domain/entity/create_customer_response_entity.dart';
import '../../domain/entity/customer_entity.dart';
import '../../domain/entity/customer_type_entity.dart';
import '../../domain/entity/error_entity.dart';
import '../../domain/repositories/customer_repository.dart';
import '../api/response/error_response.dart';
import '../datasource/customers/customers_datasource.dart';
import '../mapper/exception_mapper.dart';

class CustomerRepositoryImpl implements CustomerRepository {
  final CustomersDatasource dataSource;

  CustomerRepositoryImpl({required this.dataSource});

  @override
  Future<List<CustomerEntity?>> getCustomers(String searchTerm) async {
    try {
      final response = await dataSource.fetchCustomers(searchTerm);
      if (response == null) {
        throw BaseErrorEntity.noData();
      } else {
        final customersList = response
            .map((e) => CustomerMapper.fromSearchCustomerResponse(response: e))
            .toList();
        return customersList;
      }
    } on BaseErrorResponse catch (error) {
      throw ExceptionMapper.toBaseErrorEntity(error);
    }
  }

  @override
  Future<List<CustomerTypeEntity>?> getCustomerTypes() async {
    try {
      final response = await dataSource.getCustomerTypes();
      if (response == null) {
        throw BaseErrorEntity.noData();
      } else {
        final result = response.map((item) => CustomerMapper.fromCustomerTypeResponse(response: item)).toList();
        return result;
      }
    } on BaseErrorResponse catch (error) {
      throw ExceptionMapper.toBaseErrorEntity(error);
    }
  }

  @override
  Future<List<CustomerTypeEntity>?> getSellingRates() async {
    try {
      final response = await dataSource.getSellingRates();
      if (response == null) {
        throw BaseErrorEntity.noData();
      } else {
        final result = response.map((item) => CustomerMapper.fromCustomerTypeResponse(response: item)).toList();
        return result;
      }
    } on BaseErrorResponse catch (error) {
      throw ExceptionMapper.toBaseErrorEntity(error);
    }
  }

  @override
  Future<List<CustomerTypeEntity>?> getAccountManagers() async {
    try {
      final response = await dataSource.getAccountManagers();
      if (response == null) {
        throw BaseErrorEntity.noData();
      } else {
        final result = response.map((item) => CustomerMapper.fromCustomerTypeResponse(response: item)).toList();
        return result;
      }
    } on BaseErrorResponse catch (error) {
      throw ExceptionMapper.toBaseErrorEntity(error);
    }
  }

  @override
  Future<List<CustomerTypeEntity>?> getAreas() async {
    try {
      final response = await dataSource.getAreas();
      if (response == null) {
        throw BaseErrorEntity.noData();
      } else {
        final result = response.map((item) => CustomerMapper.fromCustomerTypeResponse(response: item)).toList();
        return result;
      }
    } on BaseErrorResponse catch (error) {
      throw ExceptionMapper.toBaseErrorEntity(error);
    }
  }

  @override
  Future<List<CustomerTagsEntity>?> getCustomerTags() async {
    try {
      final response = await dataSource.getCustomerTags();
      if (response == null) {
        throw BaseErrorEntity.noData();
      } else {
        final result = response.map((item) => CustomerMapper.fromCustomerTagsResponse(response: item)).toList();
        return result;
      }
    } on BaseErrorResponse catch (error) {
      throw ExceptionMapper.toBaseErrorEntity(error);
    }
  }

  @override
  Future<List<CustomerTagsEntity>?> getSiteTags() async {
    try {
      final response = await dataSource.getSiteTags();
      if (response == null) {
        throw BaseErrorEntity.noData();
      } else {
        final result = response.map((item) => CustomerMapper.fromCustomerTagsResponse(response: item)).toList();
        return result;
      }
    } on BaseErrorResponse catch (error) {
      throw ExceptionMapper.toBaseErrorEntity(error);
    }
  }

  @override
  Future<CreateSiteResponseEntity> createSite(CreateSiteEntity createSiteEntity) async {
    try {
      CreateSiteRequest request = CustomerMapper.toRequest(entity: createSiteEntity);
      final response = await dataSource.createSite(request);
      if (response == null) {
        throw BaseErrorEntity.noData();
      } else {
        final result = CustomerMapper.fromCreateSiteResponse(response: response);
        return result;
      }
    } on BaseErrorResponse catch (error) {
      throw ExceptionMapper.toBaseErrorEntity(error);
    }
  }

  @override
  Future<CreateCustomerResponseEntity> createCustomer(CreateSiteEntity createSiteEntity) async {
    try {
      CreateSiteRequest request = CustomerMapper.toRequest(entity: createSiteEntity);
      final response = await dataSource.createCustomer(request);
      if (response == null) {
        throw BaseErrorEntity.noData();
      } else {
        final result = CustomerMapper.fromCreateCustomerResponse(response: response);
        return result;
      }
    } on BaseErrorResponse catch (error) {
      throw ExceptionMapper.toBaseErrorEntity(error);
    }
  }
}
