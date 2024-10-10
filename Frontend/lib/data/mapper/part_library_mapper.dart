import 'package:direct_sale/data/api/response/seach_part_library_response.dart';
import 'package:direct_sale/domain/entity/part_library_entity.dart';


class PartLibraryMapper {
  static PartLibraryEntity fromPartLibraryResponse({
    required SearchPartLibraryResponse response,
  }) {
    return PartLibraryEntity(
        id: response.id,
        description: response.description,
        isDefault: response.isDefault,
        isActive: response.isActive,
        isSystemLibrary: response.isSystemLibrary);
  }
}
