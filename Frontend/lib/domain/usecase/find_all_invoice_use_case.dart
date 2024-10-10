import 'package:direct_sale/app/utils/util.dart';
import 'package:direct_sale/data/api/request/find_all_invoices_request.dart';
import 'package:direct_sale/domain/entity/all_invoice_entity.dart';
import 'package:direct_sale/domain/repositories/invoice_repository.dart';
import 'base_usecase.dart';

class FindAllInvoiceUseCase
    implements ParamUseCase<AllInvoicePagingEntity, FindAllInvoicesRequest> {
  final InvoiceRepository repository;

  FindAllInvoiceUseCase({required this.repository});

  @override
  Future<AllInvoicePagingEntity> execute(
    FindAllInvoicesRequest request,
  ) async {
    try {
      final response = await repository.findAllInvoices(request);
      return response;
    } catch (error) {
      Util.debugPrint(error.toString());
      return AllInvoicePagingEntity(allInvoiceEntity: [], totalInvoices: 0);
    }
  }
}
