import 'package:direct_sale/domain/entity/part_library_entity.dart';

abstract class LibraryRepository {
  Future<List<PartLibraryEntity?>> getPartLibrary();
}
