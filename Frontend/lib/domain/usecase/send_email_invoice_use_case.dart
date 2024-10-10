import '../entity/error_entity.dart';
import '../repositories/invoice_repository.dart';
import 'base_usecase.dart';

class SendEmailInvoiceUseCase implements ParamUseCase<bool, Map<String, dynamic>> {
  final InvoiceRepository repository;

  SendEmailInvoiceUseCase({required this.repository});

  @override
  Future<bool> execute(
      Map<String, dynamic> request
  ) async {
    try {
      final result = await repository.sendEmailInvoice(request);
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
