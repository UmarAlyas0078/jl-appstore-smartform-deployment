import 'package:direct_sale/di/config_module.dart';
import 'package:direct_sale/domain/usecase/base_usecase.dart';

import '../../../data/api/request/update_nominal_code_request.dart';
import '../../entity/error_entity.dart';
import '../../entity/nominal_code_update_entity.dart';
import '../../entity/update_nominal_code_entity.dart';
import '../../repositories/invoice_repository.dart';

class UpdateNominalCodeUseCase with ConfigModule implements ParamUseCase<NominalCodeUpdateEntity?, UpdateNominalCodeUseCaseParams> {
  UpdateNominalCodeUseCase({required this.invoiceRepository});

  final InvoiceRepository invoiceRepository;

  @override
  Future<NominalCodeUpdateEntity?> execute(UpdateNominalCodeUseCaseParams params) async {
    try {
      var updateNominalCodeRequest = UpdateNominalCodeRequest(
        nominalCodeId: params.entity.nominalCodeId,
        nominalCode: params.entity.nominalCode,
        nominalCodeDescription: params.entity.nominalCodeDescription,
        invoiceGuid: params.entity.invoiceGuid,
      );
      final result = await invoiceRepository.updateNominalCode(
        updateNominalCodeRequest,
        params.invoiceLineId,
      );
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}

class UpdateNominalCodeUseCaseParams {
  UpdateNominalCodeUseCaseParams(
      {required this.entity, required this.invoiceLineId});

  final UpdateNominalCodeEntity entity;
  final String invoiceLineId;
}
