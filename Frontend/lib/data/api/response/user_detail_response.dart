class UserDetailResponse {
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

  UserDetailResponse({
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

  factory UserDetailResponse.fromJson(Map<String, dynamic> json) {
    return UserDetailResponse(
      id: json['Id'],
      guidId: json['GuidId'],
      tenantId: json['TenantId'],
      name: json['Name'],
      emailAddress: json['EmailAddress'],
      clientName: json['ClientName'],
      clientAliases: json['ClientAliases'],
      lastLoginDate: DateTime.parse(json['LastLoginDate']),
      lastFailedAttemptDate: json['LastFailedAttemptDate'],
      failedAttemptsCount: json['FailedAttemptsCount'],
      clientId: json['ClientId'],
      active: json['Active'],
      primaryUserId: json['PrimaryUserId'],
      isPrimaryUser: json['IsPrimaryUser'],
      joblogicId: json['JoblogicId'],
      stripeId: json['StripeId'],
      country: json['Country'],
      countryCode: json['CountryCode'],
      groupId: json['GroupId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Id': id,
      'GuidId': guidId,
      'TenantId': tenantId,
      'Name': name,
      'EmailAddress': emailAddress,
      'ClientName': clientName,
      'ClientAliases': clientAliases,
      'LastLoginDate': lastLoginDate.toIso8601String(),
      'LastFailedAttemptDate': lastFailedAttemptDate,
      'FailedAttemptsCount': failedAttemptsCount,
      'ClientId': clientId,
      'Active': active,
      'PrimaryUserId': primaryUserId,
      'IsPrimaryUser': isPrimaryUser,
      'JoblogicId': joblogicId,
      'StripeId': stripeId,
      'Country': country,
      'CountryCode': countryCode,
      'GroupId': groupId,
    };
  }
}
