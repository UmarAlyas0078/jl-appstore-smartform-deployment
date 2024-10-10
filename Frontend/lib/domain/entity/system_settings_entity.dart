class SystemSettingsEntity {
  final int? keyId;
  final String? value;
  final String? tenantId;
  final DateTime? createdAt;

  SystemSettingsEntity({
    this.keyId,
    this.value,
    this.tenantId,
    this.createdAt,
  });
}
