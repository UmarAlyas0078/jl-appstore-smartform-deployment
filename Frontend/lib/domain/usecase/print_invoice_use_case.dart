import '../entity/error_entity.dart';
import '../entity/invoice_entity.dart';
import '../repositories/invoice_repository.dart';
import 'base_usecase.dart';

class PrintInvoiceUseCase implements ParamUseCase<InvoiceEntity, String> {
  final InvoiceRepository repository;

  PrintInvoiceUseCase({required this.repository});

  @override
  Future<InvoiceEntity> execute(String params) async {
    try {
      final result = await repository.printInvoice(params);
      return result;
     } on BaseErrorEntity catch (error) {
       throw error.message ?? '';
     }
  }
}
