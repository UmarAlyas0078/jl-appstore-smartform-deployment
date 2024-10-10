class SystemSettingsResponse {
  final int? keyId;
  final String? value;
  final String? tenantId;
  final DateTime? createdAt;

  SystemSettingsResponse({
    this.keyId,
    this.value,
    this.tenantId,
    this.createdAt,
  });

  factory SystemSettingsResponse.fromJson(Map<String, dynamic> json) {
    return SystemSettingsResponse(
      keyId: json['KeyId'] as int?,
      value: json['Value'] as String?,
      tenantId: json['TenantId'] as String?,
      createdAt: json['CreatedAt'] != null
          ? DateTime.parse(json['CreatedAt'] as String)
          : null,
    );
  }
}
