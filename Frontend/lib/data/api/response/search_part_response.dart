import 'package:json_annotation/json_annotation.dart';

part 'search_part_response.g.dart'; // This file will be generated

@JsonSerializable()
class SearchPartResponse {
  @JsonKey(name: 'Id')
  final int id;

  @JsonKey(name: 'PartNumber')
  final String partNumber;

  @JsonKey(name: 'Description')
  final String description;

  @JsonKey(name: 'SellPrice')
  final double sellPrice;

  @JsonKey(name: 'Price')
  final double price;

  @JsonKey(name: 'IsAsset')
  final bool isAsset;

  @JsonKey(name: 'EquipmentClass')
  final String? equipmentClass;

  @JsonKey(name: 'ProductCategoryId')
  final String? productCategoryId;

  @JsonKey(name: 'Make')
  final String? make;

  @JsonKey(name: 'Model')
  final String? model;

  @JsonKey(name: 'PartLibraryId')
  final int? partLibraryId;

  @JsonKey(name: 'PartUniqueId')
  final String? partUniqueId;

  @JsonKey(name: 'Quantity')
  final int quantity;

  @JsonKey(name: 'IsEquipment')
  final bool isEquipment;

  @JsonKey(name: 'CustomReference')
  final String? customReference;

  @JsonKey(name: 'CategoryId')
  final String? categoryId;

  SearchPartResponse({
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

  factory SearchPartResponse.fromJson(Map<String, dynamic> json) =>
      _$SearchPartResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SearchPartResponseToJson(this);
}
