import 'package:direct_sale/domain/entity/part_library_entity.dart';
import 'package:direct_sale/domain/repositories/part_library_repository.dart';

import '../entity/error_entity.dart';
import 'base_usecase.dart';

class FetchPartLibraryUseCase implements NoParamUseCase<List<PartLibraryEntity?>> {
  final LibraryRepository repository;

  FetchPartLibraryUseCase({required this.repository});

  @override
  Future<List<PartLibraryEntity?>> execute() async {
    try {
      final partLibrary = await repository.getPartLibrary();
      return partLibrary;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
