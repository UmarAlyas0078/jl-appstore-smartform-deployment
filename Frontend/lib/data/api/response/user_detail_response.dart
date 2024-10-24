class UserDetailResponse {
  String emailAddress;
  String? name;
  String tenantId;
  bool? isActive;
  String? country;
  String? countryCode;

  UserDetailResponse({
    required this.emailAddress,
    required this.name,
    required this.tenantId,
    required this.isActive,
    required this.country,
    required this.countryCode,
  });

  // Factory method to create an instance from JSON
  factory UserDetailResponse.fromJson(Map<String, dynamic> json) {
    return UserDetailResponse(
      emailAddress: json['EmailAddress'],  // Match the fields in your response
      name: json['Name'],
      tenantId: json['TenantId'],
      isActive: json['Active'],
      country: json['Country'],
      countryCode: json['CountryCode'],
    );
  }

  // Method to convert instance to JSON
  Map<String, dynamic> toJson() {
    return {
      'EmailAddress': emailAddress,  // Match the fields in your response
      'Name': name,
      'TenantId': tenantId,
      'IsActive': isActive,
      'Country': country,
      'CountryCode': countryCode,
    };
  }
}
