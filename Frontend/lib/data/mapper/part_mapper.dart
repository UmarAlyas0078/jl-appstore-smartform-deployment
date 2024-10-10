import 'package:direct_sale/data/api/response/search_part_response.dart';

import '../../domain/entity/part_entity.dart';


class PartMapper {
  static PartEntity fromPartResponse({
    required SearchPartResponse response,
  }) {
    return PartEntity(
      id: response.id,
      partNumber: response.partNumber,
      description: response.description,
      sellPrice: response.sellPrice,
      price: response.price,
      isAsset: response.isAsset,
      equipmentClass: response.equipmentClass,
      productCategoryId: response.productCategoryId,
      partUniqueId: response.partUniqueId,
      make: response.make,
      model: response.model,
      partLibraryId: response.partLibraryId,
      quantity: response.quantity,
      isEquipment: response.isEquipment,
      customReference: response.customReference,
      categoryId: response.categoryId,
    );
  }
}
