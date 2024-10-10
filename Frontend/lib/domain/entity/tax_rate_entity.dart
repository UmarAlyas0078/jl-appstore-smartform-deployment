class TaxRateEntity {
  final String id;
  final String code;
  final double? value;
  final String description;
  final bool isDefault;

  TaxRateEntity({
    required this.id,
    required this.code,
    required this.value,
    required this.description,
    required this.isDefault,
  });

}
