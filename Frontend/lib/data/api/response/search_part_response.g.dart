// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_part_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchPartResponse _$SearchPartResponseFromJson(Map<String, dynamic> json) =>
    SearchPartResponse(
      id: (json['Id'] as num).toInt(),
      partNumber: json['PartNumber'] as String,
      description: json['Description'] as String,
      sellPrice: (json['SellPrice'] as num).toDouble(),
      price: (json['Price'] as num).toDouble(),
      isAsset: json['IsAsset'] as bool,
      equipmentClass: json['EquipmentClass'] as String?,
      productCategoryId: json['ProductCategoryId'] as String?,
      make: json['Make'] as String?,
      model: json['Model'] as String?,
      partLibraryId: (json['PartLibraryId'] as num?)?.toInt(),
      partUniqueId: json['PartUniqueId'] as String?,
      quantity: (json['Quantity'] as num).toInt(),
      isEquipment: json['IsEquipment'] as bool,
      customReference: json['CustomReference'] as String?,
      categoryId: json['CategoryId'] as String?,
    );

Map<String, dynamic> _$SearchPartResponseToJson(SearchPartResponse instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'PartNumber': instance.partNumber,
      'Description': instance.description,
      'SellPrice': instance.sellPrice,
      'Price': instance.price,
      'IsAsset': instance.isAsset,
      'EquipmentClass': instance.equipmentClass,
      'ProductCategoryId': instance.productCategoryId,
      'Make': instance.make,
      'Model': instance.model,
      'PartLibraryId': instance.partLibraryId,
      'PartUniqueId': instance.partUniqueId,
      'Quantity': instance.quantity,
      'IsEquipment': instance.isEquipment,
      'CustomReference': instance.customReference,
      'CategoryId': instance.categoryId,
    };
