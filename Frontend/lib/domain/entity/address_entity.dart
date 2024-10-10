class AddressEntity {
  const AddressEntity({
    required this.street1,
    required this.street2,
    required this.town,
    required this.postCode,
  });

  final String? street1;
  final String? street2;
  final String? town;
  final String? postCode;

  String? get fullAddress {
    return [street1, street2, town, postCode]
        .where((element) => element != null && element.isNotEmpty)
        .toList()
        .join(', ');
  }

  String? get addressNoPostcode {
    return [street1, street2, town]
        .where((element) => element != null && element.isNotEmpty)
        .toList()
        .join(', ');
  }

  AddressEntity copyWith({
    String? street1,
    String? street2,
    String? town,
    String? postCode,
  }) {
    return AddressEntity(
      street1: street1 ?? this.street1,
      street2: street2 ?? this.street2,
      town: town ?? this.town,
      postCode: postCode ?? this.postCode,
    );
  }
}
