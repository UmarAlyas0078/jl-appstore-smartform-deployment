class UpdateNominalCodeRequest {
  UpdateNominalCodeRequest({
    required this.nominalCodeId,
    required this.nominalCode,
    required this.nominalCodeDescription,
    this.invoiceGuid,
  });

  final String nominalCodeId;
  final String nominalCode;
  final String? nominalCodeDescription;
  final String? invoiceGuid;

  Map<String, dynamic> toJson() {
    return {
      'nominalCodeId': nominalCodeId,
      'nominalCode': nominalCode,
      'nominalCodeDescription': nominalCodeDescription,
      'invoiceGuid': invoiceGuid,
    };
  }
}
