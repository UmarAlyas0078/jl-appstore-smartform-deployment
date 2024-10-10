import 'package:direct_sale/di/config_module.dart';
import 'package:direct_sale/domain/usecase/base_usecase.dart';

import '../../../data/api/request/invoice_update_address_request.dart';
import '../../entity/error_entity.dart';
import '../../entity/invoice_update_address_entity.dart';
import '../../repositories/invoice_repository.dart';

class InvoiceUpdateAddressUseCase with ConfigModule
    implements ParamUseCase<InvoiceUpdateAddressEntity?, InvoiceUpdateAddressUseCaseParams> {
  InvoiceUpdateAddressUseCase({required this.invoiceRepository});

  final InvoiceRepository invoiceRepository;

  @override
  Future<InvoiceUpdateAddressEntity?> execute(InvoiceUpdateAddressUseCaseParams params) async {
    try {
      final result = await invoiceRepository.invoiceUpdateAddress(params.request);
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}

class InvoiceUpdateAddressUseCaseParams {
  InvoiceUpdateAddressUseCaseParams({
    required this.request,
  });

  final InvoiceUpdateAddressRequest request;
}
