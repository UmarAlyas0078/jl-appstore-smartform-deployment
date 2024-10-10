import 'package:direct_sale/data/datasource/library/part_library_datasource.dart';
import 'package:direct_sale/data/mapper/part_library_mapper.dart';
import 'package:direct_sale/domain/entity/part_library_entity.dart';
import 'package:direct_sale/domain/repositories/part_library_repository.dart';

import '../../domain/entity/error_entity.dart';
import '../api/response/error_response.dart';
import '../mapper/exception_mapper.dart';

class LibraryRepositoryImpl implements LibraryRepository {
  final PartLibraryDataSource dataSource;

  LibraryRepositoryImpl({required this.dataSource});

  @override
  Future<List<PartLibraryEntity?>> getPartLibrary() async {
    try {
      final response = await dataSource.getPartsLibrary();
      if (response == null) {
        throw BaseErrorEntity.noData();
      } else {
        final partLibraryList = response
            .map((e) => PartLibraryMapper.fromPartLibraryResponse(response: e))
            .toList();
        return partLibraryList;
      }
    } on BaseErrorResponse catch (error) {
      throw ExceptionMapper.toBaseErrorEntity(error);
    }
  }
}
