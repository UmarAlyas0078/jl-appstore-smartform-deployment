import 'package:direct_sale/domain/entity/part_entity.dart';

abstract class PartRepository {
  Future<List<PartEntity?>> getParts(String partLibraryId);
}
