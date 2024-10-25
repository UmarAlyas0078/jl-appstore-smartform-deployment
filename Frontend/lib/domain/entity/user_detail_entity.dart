class UserDetailEntity {
  String emailAddress;
  String name;
  String tenantId;
  bool isActive;
  String country;
  String countryCode;

  UserDetailEntity({
    required this.emailAddress,
    required this.name,
    required this.tenantId,
    required this.isActive,
    required this.country,
    required this.countryCode,
  });
}
