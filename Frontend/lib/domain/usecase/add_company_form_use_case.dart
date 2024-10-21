import 'package:smart_form_deployment/data/api/request/company_form_request.dart';
import 'package:smart_form_deployment/domain/entity/company_form_entity.dart';
import 'package:smart_form_deployment/domain/usecase/base_usecase.dart';

import '../entity/error_entity.dart';
import '../repositories/company_form_repository.dart';

class AddCompanyFormUseCase
    implements ParamUseCase<CompanyFormEntity, CompanyFormRequest> {
  final CompanyFormRepository repository;

  AddCompanyFormUseCase({required this.repository});

  @override
  Future<CompanyFormEntity> execute(CompanyFormRequest params) async {
    try {
      final result = await repository.addCompanyForm(params);
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
