import 'package:direct_sale/di/config_module.dart';
import 'package:direct_sale/domain/entity/customer_tags_entity.dart';
import 'package:direct_sale/domain/repositories/customer_repository.dart';
import 'package:direct_sale/domain/usecase/base_usecase.dart';

import '../entity/error_entity.dart';

class SiteTagsUseCase with ConfigModule implements NoParamUseCase<List<CustomerTagsEntity>?> {
  SiteTagsUseCase({required this.customerRepository});

  final CustomerRepository customerRepository;

  @override
  Future<List<CustomerTagsEntity>?> execute() async {
    try {
      final result = await customerRepository.getSiteTags();
      return result ?? [];
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
