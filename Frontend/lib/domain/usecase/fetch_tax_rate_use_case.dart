import 'package:direct_sale/domain/entity/tax_rate_entity.dart';
import 'package:direct_sale/domain/repositories/tax_rate_repository.dart';

import '../entity/error_entity.dart';
import 'base_usecase.dart';

class FetchTaxRateUseCase implements NoParamUseCase<List<TaxRateEntity?>> {
  final TaxRateRepository repository;

  FetchTaxRateUseCase({required this.repository});

  @override
  Future<List<TaxRateEntity?>> execute() async {
    try {
      final taxRates = await repository.getTaxRates();
      return taxRates;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
