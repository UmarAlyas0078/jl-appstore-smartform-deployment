import '../entity/error_entity.dart';
import '../repositories/invoice_repository.dart';
import 'base_usecase.dart';

class DeleteInvoiceUseCase implements ParamUseCase<bool, String> {
  final InvoiceRepository repository;

  DeleteInvoiceUseCase({required this.repository});

  @override
  Future<bool> execute(String param,) async {
    try {
      final result = await repository.deleteInvoice(param);
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
