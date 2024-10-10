import 'package:direct_sale/data/api/request/create_invoice_request.dart';

import '../entity/error_entity.dart';
import '../entity/invoice_data_entity.dart';
import '../repositories/invoice_repository.dart';
import 'base_usecase.dart';

class CreateInvoiceUseCase
    implements ParamUseCase<InvoiceDataEntity?, CreateInvoiceRequest> {
  final InvoiceRepository repository;

  CreateInvoiceUseCase({required this.repository});

  @override
  Future<InvoiceDataEntity?> execute(CreateInvoiceRequest params) async {
    try {
      final result = await repository.createInvoice(params);
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
