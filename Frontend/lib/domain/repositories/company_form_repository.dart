import 'package:smart_form_deployment/data/api/request/company_form_request.dart';
import 'package:smart_form_deployment/data/api/request/delete_company_form_request.dart';
import 'package:smart_form_deployment/domain/entity/company_form_entity.dart';

import '../../data/api/request/get_company_form_request.dart';
import '../entity/industry_entity.dart';

abstract class CompanyFormRepository {
  Future<CompanyFormPagingEntity> getCompanyForms(BasePagingRequest request);

  Future<List<IndustryEntity>> getIndustries(BasePagingRequest request);

  Future<CompanyFormEntity> addCompanyForm(CompanyFormRequest request);

  Future<CompanyFormEntity> updateCompanyForm(CompanyFormRequest request);

  Future<CompanyFormEntity> deleteCompanyForm(DeleteCompanyFormRequest request);
}
