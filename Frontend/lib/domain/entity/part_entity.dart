class PartEntity {
  final int id;
  final String partNumber;
  final String description;
  final double sellPrice;
  final double price;
  final bool isAsset;
  final String? equipmentClass;
  final String? productCategoryId;
  final String? make;
  final String? model;
  final int? partLibraryId;
  final String? partUniqueId;
  final int quantity;
  final bool isEquipment;
  final String? customReference;
  final String? categoryId;

  PartEntity( {
    required this.id,
    required this.partNumber,
    required this.description,
    required this.sellPrice,
    required this.price,
    required this.isAsset,
    this.equipmentClass,
    this.productCategoryId,
    this.make,
    this.model,
    this.partLibraryId,
    this.partUniqueId,
    required this.quantity,
    required this.isEquipment,
    this.customReference,
    this.categoryId,
  });

}
