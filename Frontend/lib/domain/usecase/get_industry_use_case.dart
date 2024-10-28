import 'package:smart_form_deployment/data/api/request/get_company_form_request.dart';
import 'package:smart_form_deployment/domain/entity/industry_entity.dart';
import 'package:smart_form_deployment/domain/repositories/company_form_repository.dart';
import 'package:smart_form_deployment/domain/usecase/base_usecase.dart';

import '../entity/error_entity.dart';

class GetIndustryUseCase
    implements ParamUseCase<List<IndustryEntity>, BasePagingRequest> {
  final CompanyFormRepository repository;

  GetIndustryUseCase({required this.repository});

  @override
  Future<List<IndustryEntity>> execute(BasePagingRequest params) async {
    try {
      final result = await repository.getIndustries(params);
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
