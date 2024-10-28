import 'package:smart_form_deployment/domain/entity/job_type_entity.dart';
import 'package:smart_form_deployment/domain/repositories/job_types_repository.dart';

import '../entity/error_entity.dart';
import 'base_usecase.dart';

class SearchJobTypesUseCase extends ParamUseCase<List<JobTypeEntity>, String> {
  final JobTypesRepository jobTypesRepository;

  SearchJobTypesUseCase({required this.jobTypesRepository});

  @override
  Future<List<JobTypeEntity>> execute(String params) async {
    try {
      final result = await jobTypesRepository.getJobTypesList(params);
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
