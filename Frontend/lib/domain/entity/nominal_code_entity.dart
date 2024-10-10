class NominalCodeEntity {
  final String id;
  final String code;
  final String? description;
  final String? nominalCodeType;
  final bool? isDefault;

  NominalCodeEntity({
    required this.id,
    required this.code,
    this.description,
    this.nominalCodeType,
    this.isDefault,
  });
}
