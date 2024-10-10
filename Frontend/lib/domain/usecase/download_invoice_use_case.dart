import '../entity/error_entity.dart';
import '../entity/invoice_entity.dart';
import '../repositories/invoice_repository.dart';
import 'base_usecase.dart';

class DownloadInvoiceUseCase implements ParamUseCase<InvoiceEntity?, String> {
  final InvoiceRepository repository;

  DownloadInvoiceUseCase({required this.repository});

  @override
  Future<InvoiceEntity?> execute(String params) async {
    try {
      final result = await repository.downloadInvoice(params);
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
