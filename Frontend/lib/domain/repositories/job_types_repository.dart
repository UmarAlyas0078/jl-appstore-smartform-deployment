import 'package:smart_form_deployment/domain/entity/job_type_entity.dart';

abstract class JobTypesRepository {
  Future<List<JobTypeEntity>> getJobTypesList(String searchFilter);
}
