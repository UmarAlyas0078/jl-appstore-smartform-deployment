class IndustryEntity {
  int? id;
  String? name;
  String? uniqueId;
  bool selected;

  IndustryEntity({
    required this.id,
    required this.name,
    required this.uniqueId,
    this.selected = false,
  });

  IndustryEntity copyWith({
    int? id,
    String? name,
    String? uniqueId,
    bool? selected,
  }) =>
      IndustryEntity(
        id: id ?? this.id,
        name: name ?? this.name,
        uniqueId: uniqueId ?? this.uniqueId,
        selected: selected ?? this.selected,
      );
}
