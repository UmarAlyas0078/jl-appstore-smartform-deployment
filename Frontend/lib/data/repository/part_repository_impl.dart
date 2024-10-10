import 'package:direct_sale/data/datasource/part/part_datasource.dart';
import 'package:direct_sale/data/mapper/part_mapper.dart';
import 'package:direct_sale/domain/entity/part_entity.dart';
import 'package:direct_sale/domain/repositories/part_repository.dart';

import '../../domain/entity/error_entity.dart';
import '../api/response/error_response.dart';
import '../mapper/exception_mapper.dart';

class PartRepositoryImpl implements PartRepository {
  final PartDataSource dataSource;

  PartRepositoryImpl({required this.dataSource});

  @override
  Future<List<PartEntity?>> getParts(String partLibraryId) async {
    try {
      final response = await dataSource.getParts(partLibraryId);
      if (response == null) {
        throw BaseErrorEntity.noData();
      } else {
        final partList = response
            .map((e) => PartMapper.fromPartResponse(response: e))
            .toList();
        return partList;
      }
    } on BaseErrorResponse catch (error) {
      throw ExceptionMapper.toBaseErrorEntity(error);
    }
  }
}
