import 'package:direct_sale/di/config_module.dart';
import 'package:direct_sale/domain/entity/nominal_code_entity.dart';
import 'package:direct_sale/domain/usecase/base_usecase.dart';

import '../../entity/error_entity.dart';
import '../../repositories/invoice_repository.dart';

class NominalCodeUseCase with ConfigModule implements NoParamUseCase<List<NominalCodeEntity>?> {
  NominalCodeUseCase({required this.invoiceRepository});

  final InvoiceRepository invoiceRepository;

  @override
  Future<List<NominalCodeEntity>?> execute() async {
    try {
      final result = await invoiceRepository.getNominalCode();
      return result ?? [];
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
