class DropDownItem<T> {
  final String id;
  final String title;
  final String? subtitle;
  final T model;

  DropDownItem(
      {required this.id,
      required this.title,
      this.subtitle,
      required this.model});
}

class User {
  final String id;
  final String name;

  User(this.id, this.name);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is User && other.id == id; // Compare by ID
  }

  @override
  int get hashCode => id.hashCode; // Use ID for hash code
}
