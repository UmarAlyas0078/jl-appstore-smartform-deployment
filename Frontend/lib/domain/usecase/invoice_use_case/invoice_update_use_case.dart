import 'package:direct_sale/data/mapper/invoice_mapper_extension.dart';
import 'package:direct_sale/di/config_module.dart';
import 'package:direct_sale/domain/usecase/base_usecase.dart';

import '../../entity/error_entity.dart';
import '../../entity/invoice_detail_entity.dart';
import '../../entity/invoice_update_address_entity.dart';
import '../../repositories/invoice_repository.dart';

class InvoiceUpdateUseCase with ConfigModule implements ParamUseCase<InvoiceUpdateAddressEntity?, InvoiceUpdateUseCaseParams> {
  InvoiceUpdateUseCase({required this.invoiceRepository});

  final InvoiceRepository invoiceRepository;

  @override
  Future<InvoiceUpdateAddressEntity?> execute(InvoiceUpdateUseCaseParams params) async {
    try {
      final result = await invoiceRepository.invoiceUpdate(params.request.toInvoiceUpdateRequest());
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}

class InvoiceUpdateUseCaseParams {
  InvoiceUpdateUseCaseParams({
    required this.request,
  });

  final InvoiceDetailEntity request;
}
