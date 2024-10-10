import 'package:direct_sale/domain/entity/part_entity.dart';
import 'package:direct_sale/domain/entity/part_library_entity.dart';
import 'package:direct_sale/domain/entity/tax_rate_entity.dart';

class Part {
  String partName;
  double partQuantity;
  double costPerUnit;
  double sellPerUnit;
  double discountedBy;
  double taxRate;
  double total;
  PartEntity? partEntity;
  PartLibraryEntity? partLibraryEntity;
  TaxRateEntity? taxRateEntity;
  bool usePartFromLibrary;

  Part({
    required this.partName,
    required this.partQuantity,
    required this.costPerUnit,
    required this.sellPerUnit,
    required this.discountedBy,
    required this.taxRate,
    required this.usePartFromLibrary,
    required this.total,
    this.partEntity,
    this.partLibraryEntity,
    this.taxRateEntity,
  });
}
