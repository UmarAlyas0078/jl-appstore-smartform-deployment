import 'package:smart_form_deployment/data/api/request/get_company_form_request.dart';
import 'package:smart_form_deployment/domain/entity/company_form_entity.dart';
import 'package:smart_form_deployment/domain/repositories/company_form_repository.dart';
import 'package:smart_form_deployment/domain/usecase/base_usecase.dart';

import '../entity/error_entity.dart';

class GetCompanyFormUseCase
    implements ParamUseCase<CompanyFormPagingEntity, GetCompanyFormRequest> {
  final CompanyFormRepository repository;

  GetCompanyFormUseCase({required this.repository});

  @override
  Future<CompanyFormPagingEntity> execute(GetCompanyFormRequest params) async {
    try {
      final result = await repository.getCompanyForms(params);
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
