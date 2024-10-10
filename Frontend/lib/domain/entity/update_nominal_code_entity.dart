class UpdateNominalCodeEntity {
  final String nominalCodeId;
  final String nominalCode;
  final String? nominalCodeDescription;
  final String? invoiceGuid;

  UpdateNominalCodeEntity({
    required this.nominalCodeId,
    required this.nominalCode,
    required this.nominalCodeDescription,
    required this.invoiceGuid,
  });
}
