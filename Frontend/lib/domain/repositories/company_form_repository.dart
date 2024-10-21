import 'package:smart_form_deployment/domain/entity/company_form_entity.dart';

import '../../data/api/request/company_form_request.dart';

abstract class CompanyFormRepository {
  Future<CompanyFormPagingEntity> getCompanyForms(CompanyFormRequest request);
}
