class CustomerEntity {
  final int id;
  final String name;
  final String uniqueId;
  var isSelected = false;

  CustomerEntity({
    required this.id,
    required this.name,
    required this.uniqueId,
    this.isSelected = false,
  });

  CustomerEntity copyWith({int? id, String? name, bool? isSelected, String? uniqueId}) {
    return CustomerEntity(
      id: id ?? this.id,
      uniqueId: uniqueId ?? this.uniqueId,
      name: name ?? this.name,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}
