import 'package:smart_form_deployment/data/datasource/customer/customers_datasource.dart';
import 'package:smart_form_deployment/data/mapper/customer_mapper.dart';
import 'package:smart_form_deployment/data/mapper/form_rules_mapper.dart';
import 'package:smart_form_deployment/domain/entity/customer_entity.dart';
import 'package:smart_form_deployment/domain/entity/delete_form_rule_entity.dart';
import 'package:smart_form_deployment/domain/entity/form_rules_entity.dart';
import 'package:smart_form_deployment/domain/repositories/customers_repository.dart';

import '../../app/utils/app_connectivity.dart';
import '../../domain/entity/error_entity.dart';
import '../api/request/find_all_form_rules_request.dart';
import '../api/response/error_response.dart';
import '../mapper/exception_mapper.dart';

class CustomersRepositoryImpl extends CustomersRepository {
  CustomersRepositoryImpl({required this.customersDatasource});

  final CustomersDatasource customersDatasource;

  @override
  Future<List<CustomerEntity>> getCustomers(
      String searchFilter, String siteId) async {
    try {
      final response =
          await customersDatasource.getCustomers(searchFilter, siteId);
      if (response == null) {
        throw BaseErrorEntity.noData();
      } else {
        final customerEntity = response
            .map(
              (item) => CustomerMapper.toCustomerEntity(item),
            )
            .toList();
        return customerEntity;
      }
    } on BaseErrorResponse catch (error) {
      throw ExceptionMapper.toBaseErrorEntity(error);
    }
  }

  @override
  Future<List<CustomerEntity>?> getSites(
      String searchFilter, String customerId) async {
    try {
      final response =
          await customersDatasource.getSites(searchFilter, customerId);
      if (response == null) {
        throw BaseErrorEntity.noData();
      } else {
        final customerEntity = response
            .map(
              (item) => CustomerMapper.toCustomerEntity(item),
            )
            .toList();
        return customerEntity;
      }
    } on BaseErrorResponse catch (error) {
      throw ExceptionMapper.toBaseErrorEntity(error);
    }
  }

  @override
  Future<List<CustomerEntity>?> getJobType(String searchFilter) async {
    try {
      final response = await customersDatasource.getJobType(searchFilter);
      if (response == null) {
        throw BaseErrorEntity.noData();
      } else {
        final customerEntity = response
            .map(
              (item) => CustomerMapper.toCustomerEntity(item),
            )
            .toList();
        return customerEntity;
      }
    } on BaseErrorResponse catch (error) {
      throw ExceptionMapper.toBaseErrorEntity(error);
    }
  }

  @override
  Future<List<CustomerEntity>?> getJobTrade(String searchFilter) async {
    try {
      final response = await customersDatasource.getJobTrade(searchFilter);
      if (response == null) {
        throw BaseErrorEntity.noData();
      } else {
        final customerEntity = response
            .map(
              (item) => CustomerMapper.toCustomerEntity(item),
            )
            .toList();
        return customerEntity;
      }
    } on BaseErrorResponse catch (error) {
      throw ExceptionMapper.toBaseErrorEntity(error);
    }
  }

  @override
  Future<List<CustomerEntity>?> getAssetsClass(String searchFilter) async {
    try {
      final response = await customersDatasource.getAssetsClass(searchFilter);
      if (response == null) {
        throw BaseErrorEntity.noData();
      } else {
        final customerEntity = response
            .map(
              (item) => CustomerMapper.toCustomerEntity(item),
            )
            .toList();
        return customerEntity;
      }
    } on BaseErrorResponse catch (error) {
      throw ExceptionMapper.toBaseErrorEntity(error);
    }
  }

  @override
  Future<AllFormRulesEntityPagingEntity> getFormRules(
      FindAllFormRulesRequest request) async {
    if (await AppConnectivity.instance.isInternetAvailable()) {
      try {
        final response = await customersDatasource.getFormRules(request);
        if (response.data == null) {
          throw BaseErrorEntity.noData();
        } else {
          final allFormRules = response.data
              ?.map(
                (item) => FormRulesMapper.fromResponseToEntity(item),
              )
              .toList();
          return AllFormRulesEntityPagingEntity(
            formRulesEntity: allFormRules ?? [],
            totalItems: response.total ?? 0,
          );
        }
      } on BaseErrorResponse catch (error) {
        throw ExceptionMapper.toBaseErrorEntity(error);
      }
    } else {
      throw BaseErrorEntity.noNetworkError();
    }
  }

  @override
  Future<DeleteFormRuleEntity> deleteFormRule(int id) async {
    try {
      final response = await customersDatasource.deleteFormRule(id);
      if (response == null) {
        throw BaseErrorEntity.noData();
      }
      return FormRulesMapper.fromDeleteFormRuleResponseToEntity(response);
    } on BaseErrorResponse catch (error) {
      throw ExceptionMapper.toBaseErrorEntity(error);
    }
  }
}
