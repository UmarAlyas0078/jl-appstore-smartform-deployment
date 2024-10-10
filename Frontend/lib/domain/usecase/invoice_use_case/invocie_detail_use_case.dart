import 'package:direct_sale/di/config_module.dart';
import 'package:direct_sale/domain/entity/invoice_detail_entity.dart';
import 'package:direct_sale/domain/usecase/base_usecase.dart';

import '../../../data/api/request/invoice_detail_request.dart';
import '../../entity/error_entity.dart';
import '../../repositories/invoice_repository.dart';

class InvoiceDetailUseCase
    with ConfigModule
    implements ParamUseCase<InvoiceDetailEntity, InvoiceDetailUseCaseParams> {
  InvoiceDetailUseCase({required this.invoiceRepository});

  final InvoiceRepository invoiceRepository;

  @override
  Future<InvoiceDetailEntity> execute(InvoiceDetailUseCaseParams params) async {
    try {
      final result = await invoiceRepository.getInvoiceDetailResponse(
        InvoiceDetailRequest(searchTerm: params.searchItem),
      );
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}

class InvoiceDetailUseCaseParams {
  InvoiceDetailUseCaseParams({
    required this.searchItem,
  });

  final String searchItem;
}
