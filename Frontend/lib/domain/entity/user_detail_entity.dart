class UserDetailEntity {
  int id;
  String guidId;
  String tenantId;
  String name;
  String emailAddress;
  String clientName;
  dynamic clientAliases;
  DateTime lastLoginDate;
  dynamic lastFailedAttemptDate;
  int failedAttemptsCount;
  int clientId;
  bool active;
  String primaryUserId;
  bool isPrimaryUser;
  dynamic joblogicId;
  dynamic stripeId;
  String country;
  String countryCode;
  int groupId;

  UserDetailEntity({
    required this.id,
    required this.guidId,
    required this.tenantId,
    required this.name,
    required this.emailAddress,
    required this.clientName,
    this.clientAliases,
    required this.lastLoginDate,
    this.lastFailedAttemptDate,
    required this.failedAttemptsCount,
    required this.clientId,
    required this.active,
    required this.primaryUserId,
    required this.isPrimaryUser,
    this.joblogicId,
    this.stripeId,
    required this.country,
    required this.countryCode,
    required this.groupId,
  });
}
