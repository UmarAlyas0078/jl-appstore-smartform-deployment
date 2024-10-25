import 'package:smart_form_deployment/data/api/request/delete_company_form_request.dart';
import 'package:smart_form_deployment/domain/entity/company_form_entity.dart';
import 'package:smart_form_deployment/domain/usecase/base_usecase.dart';

import '../entity/error_entity.dart';
import '../repositories/company_form_repository.dart';

class DeleteCompanyFormUseCase
    implements ParamUseCase<CompanyFormEntity, DeleteCompanyFormRequest> {
  final CompanyFormRepository repository;

  DeleteCompanyFormUseCase({required this.repository});

  @override
  Future<CompanyFormEntity> execute(DeleteCompanyFormRequest params) async {
    try {
      final result = await repository.deleteCompanyForm(params);
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
