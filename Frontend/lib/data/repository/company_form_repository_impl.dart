import 'package:smart_form_deployment/data/api/request/company_form_request.dart';
import 'package:smart_form_deployment/data/api/request/delete_company_form_request.dart';
import 'package:smart_form_deployment/data/api/request/get_company_form_request.dart';
import 'package:smart_form_deployment/data/datasource/form/company_form_datasource.dart';
import 'package:smart_form_deployment/data/mapper/form_mapper.dart';
import 'package:smart_form_deployment/domain/entity/company_form_entity.dart';
import 'package:smart_form_deployment/domain/entity/industry_entity.dart';
import 'package:smart_form_deployment/domain/repositories/company_form_repository.dart';

import '../../app/utils/app_connectivity.dart';
import '../../domain/entity/error_entity.dart';
import '../api/response/error_response.dart';
import '../mapper/exception_mapper.dart';

class CompanyFormRepositoryImpl implements CompanyFormRepository {
  final CompanyFormDatasource dataSource;

  CompanyFormRepositoryImpl({required this.dataSource});

  @override
  Future<CompanyFormPagingEntity> getCompanyForms(
      BasePagingRequest request) async {
    if (await AppConnectivity.instance.isInternetAvailable()) {
      try {
        final response = await dataSource.getCompanyForms(request);
        if (response == null) {
          throw BaseErrorEntity.noData();
        } else {
          return CompanyFormMapper.toCompanyFormPagingEntity(response);
        }
      } on BaseErrorResponse catch (error) {
        throw ExceptionMapper.toBaseErrorEntity(error);
      }
    } else {
      throw BaseErrorEntity.noNetworkError();
    }
  }

  @override
  Future<List<IndustryEntity>> getIndustries(BasePagingRequest request) async {
    if (await AppConnectivity.instance.isInternetAvailable()) {
      try {
        final response = await dataSource.getIndustries(request);
        if (response == null) {
          throw BaseErrorEntity.noData();
        } else {
          return response
              .map((e) => CompanyFormMapper.toIndustryEntity(e))
              .toList();
        }
      } on BaseErrorResponse catch (error) {
        throw ExceptionMapper.toBaseErrorEntity(error);
      }
    } else {
      throw BaseErrorEntity.noNetworkError();
    }
  }

  @override
  Future<CompanyFormEntity> updateCompanyForm(
      CompanyFormRequest request) async {
    if (await AppConnectivity.instance.isInternetAvailable()) {
      try {
        final response = await dataSource.updateCompanyForm(request);
        if (response == null) {
          throw BaseErrorEntity.noData();
        } else {
          return CompanyFormEntity();
        }
      } on BaseErrorResponse catch (error) {
        throw ExceptionMapper.toBaseErrorEntity(error);
      }
    } else {
      throw BaseErrorEntity.noNetworkError();
    }
  }

  @override
  Future<CompanyFormEntity> addCompanyForm(CompanyFormRequest request) async {
    if (await AppConnectivity.instance.isInternetAvailable()) {
      try {
        final response = await dataSource.addCompanyForm(request);
        if (response == null) {
          throw BaseErrorEntity.noData();
        } else {
          return CompanyFormEntity();
        }
      } on BaseErrorResponse catch (error) {
        throw ExceptionMapper.toBaseErrorEntity(error);
      }
    } else {
      throw BaseErrorEntity.noNetworkError();
    }
  }

  @override
  Future<CompanyFormEntity> deleteCompanyForm(
      DeleteCompanyFormRequest request) async {
    if (await AppConnectivity.instance.isInternetAvailable()) {
      try {
        final response = await dataSource.deleteCompanyForm(request);
        if (response == null) {
          throw BaseErrorEntity.noData();
        } else {
          return CompanyFormEntity();
        }
      } on BaseErrorResponse catch (error) {
        throw ExceptionMapper.toBaseErrorEntity(error);
      }
    } else {
      throw BaseErrorEntity.noNetworkError();
    }
  }
}
