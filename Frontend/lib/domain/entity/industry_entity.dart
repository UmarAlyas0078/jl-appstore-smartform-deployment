class IndustryEntity {
  int? id;
  String? name;
  String? uniqueId;

  IndustryEntity({
    required this.id,
    required this.name,
    required this.uniqueId,
  });

  IndustryEntity copyWith({
    int? id,
    String? name,
    String? uniqueId,
  }) =>
      IndustryEntity(
        id: id ?? this.id,
        name: name ?? this.name,
        uniqueId: uniqueId ?? this.uniqueId,
      );
}
