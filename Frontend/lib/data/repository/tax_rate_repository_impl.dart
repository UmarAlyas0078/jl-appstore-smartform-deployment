import 'package:direct_sale/data/datasource/tax_rate/tax_rate_datasource.dart';
import 'package:direct_sale/data/mapper/tax_rate_mapper.dart';
import 'package:direct_sale/domain/entity/tax_rate_entity.dart';
import 'package:direct_sale/domain/repositories/tax_rate_repository.dart';

import '../../domain/entity/error_entity.dart';
import '../api/response/error_response.dart';
import '../mapper/exception_mapper.dart';

class TaxRateRepositoryImpl implements TaxRateRepository {
  final TaxRateDataSource dataSource;

  TaxRateRepositoryImpl({required this.dataSource});

  @override
  Future<List<TaxRateEntity?>> getTaxRates() async {
    try {
      final response = await dataSource.getTaxRates();
      if (response == null) {
        throw BaseErrorEntity.noData();
      } else {
        final taxRateList = response
            .map((e) => TaxRateMapper.fromSearchTacRateResponse(response: e))
            .toList();
        return taxRateList;
      }
    } on BaseErrorResponse catch (error) {
      throw ExceptionMapper.toBaseErrorEntity(error);
    }
  }
}
