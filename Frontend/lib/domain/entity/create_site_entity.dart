class CreateSiteEntity {
  final int? customerId;
  final int? userId;
  final double? latitude;
  final double? longitude;
  final String? name;
  final int? areaId;
  final String? address1;
  final String? address2;
  final String? address3;
  final String? address4;
  final String? postcode;
  final String? telephone;
  final String? contactFirstName;
  final String? contactLastName;
  final String? contactPosition;
  final String? contactEmail;
  final String? contactTelephone;
  final String? customReference;
  final List<String?>? tagIds;
  final int? sellingRateId;
  final bool? autoGenerateSiteIsEnabled;
  final String? accountNumber;
  final int? accountManagerId;

  CreateSiteEntity({
    this.customerId,
    this.userId,
    this.latitude,
    this.longitude,
    this.name,
    this.areaId,
    this.address1,
    this.address2,
    this.address3,
    this.address4,
    this.postcode,
    this.telephone,
    this.contactFirstName,
    this.contactLastName,
    this.contactPosition,
    this.contactEmail,
    this.contactTelephone,
    this.customReference,
    this.tagIds,
    this.sellingRateId,
    this.autoGenerateSiteIsEnabled,
    this.accountNumber,
    this.accountManagerId,
  });

  CreateSiteEntity copyWith({
    int? customerId,
    int? userId,
    int? areaId,
    String? name,
    double? latitude,
    double? longitude,
    String? address1,
    String? address2,
    String? address3,
    String? address4,
    String? postcode,
    String? telephone,
    String? contactFirstName,
    String? contactLastName,
    String? contactPosition,
    String? contactEmail,
    String? contactTelephone,
    String? customReference,
    List<String?>? tagIds,
    int? sellingRateId,
    bool? autoGenerateSiteIsEnabled,
    String? accountNumber,
    int? accountManagerId,
  }) {
    return CreateSiteEntity(
      customerId: customerId ?? this.customerId,
      userId: userId ?? this.userId,
      areaId: areaId ?? this.areaId,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      name: name ?? this.name,
      address1: address1 ?? this.address1,
      address2: address2 ?? this.address2,
      address3: address3 ?? this.address3,
      address4: address4 ?? this.address4,
      postcode: postcode ?? this.postcode,
      telephone: telephone ?? this.telephone,
      contactFirstName: contactFirstName ?? this.contactFirstName,
      contactLastName: contactLastName ?? this.contactLastName,
      contactPosition: contactPosition ?? this.contactPosition,
      contactEmail: contactEmail ?? this.contactEmail,
      contactTelephone: contactTelephone ?? this.contactTelephone,
      customReference: customReference ?? this.customReference,
      tagIds: tagIds ?? this.tagIds,
      sellingRateId: sellingRateId ?? this.sellingRateId,
      autoGenerateSiteIsEnabled:
          autoGenerateSiteIsEnabled ?? this.autoGenerateSiteIsEnabled,
      accountNumber: accountNumber ?? this.accountNumber,
      accountManagerId: accountManagerId ?? this.accountManagerId,
    );
  }
}
