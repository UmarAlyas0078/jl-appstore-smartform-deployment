import '../../data/api/request/find_all_invoices_request.dart';
import '../entity/error_entity.dart';
import '../entity/invoice_entity.dart';
import '../repositories/invoice_repository.dart';
import 'base_usecase.dart';

class ExportInvoiceCsvUseCase implements ParamUseCase<InvoiceEntity, FindAllInvoicesRequest> {
  final InvoiceRepository repository;

  ExportInvoiceCsvUseCase({required this.repository});

  @override
  Future<InvoiceEntity> execute(FindAllInvoicesRequest request,) async {
    try {
      final result = await repository.exportCSV(request);
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
