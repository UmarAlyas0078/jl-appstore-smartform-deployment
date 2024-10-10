import 'package:direct_sale/domain/entity/part_entity.dart';
import 'package:direct_sale/domain/repositories/part_repository.dart';

import '../entity/error_entity.dart';
import 'base_usecase.dart';

class FetchPartsUseCase implements ParamUseCase<List<PartEntity?>,String> {
  final PartRepository repository;

  FetchPartsUseCase({required this.repository});

  @override
  Future<List<PartEntity?>> execute(String partLibraryId) async {
    try {
      final parts = await repository.getParts(partLibraryId);
      return parts;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
