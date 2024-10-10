class CustomerTypeEntity {
  final String? uniqueId;
  final int? id;
  final String? stringId;
  final String? description;
  final int? displayOrder;
  final bool? isDefault;
  final bool? isOpen;

  CustomerTypeEntity({
    required this.uniqueId,
    required this.id,
    this.stringId,
    required this.description,
    required this.displayOrder,
    required this.isDefault,
    required this.isOpen,
  });
}
