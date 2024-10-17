class DropDownItem<T> {
  final String title;
  final String? subtitle;
  final T model;

  DropDownItem({required this.title, this.subtitle, required this.model});
}


// For mocking
class User {
  final int id;
  final String name;

  User(this.id, this.name);
}

List<DropDownItem<User>> mockItems() {
  return [
    DropDownItem<User>(
      title: "John Doe",
      subtitle: "Software Engineer",
      model: User(1, "John Doe"),
    ),
    DropDownItem<User>(
      title: "Jane Smith",
      subtitle: "Product Manager",
      model: User(2, "Jane Smith"),
    ),
    DropDownItem<User>(
      title: "Sam Wilson",
      subtitle: "UX Designer",
      model: User(3, "Sam Wilson"),
    ),
    DropDownItem<User>(
      title: "Lisa Brown",
      subtitle: "Data Analyst",
      model: User(4, "Lisa Brown"),
    ),
    DropDownItem<User>(
      title: "Lisa Brown",
      subtitle: "Data Analyst",
      model: User(5, "Lisa Brown"),
    ),
    DropDownItem<User>(
      title: "Lisa Brown",
      subtitle: "Data Analyst",
      model: User(6, "Lisa Brown"),
    ),
    DropDownItem<User>(
      title: "Lisa Brown",
      subtitle: "Data Analyst",
      model: User(7, "Lisa Brown"),
    ),
    DropDownItem<User>(
      title: "Lisa Brown",
      subtitle: "Data Analyst",
      model: User(8, "Lisa Brown"),
    ),
    DropDownItem<User>(
      title: "Lisa Brown",
      subtitle: "Data Analyst",
      model: User(9, "Lisa Brown"),
    ),
    DropDownItem<User>(
      title: "Lisa Brown",
      subtitle: "Data Analyst",
      model: User(9, "Lisa Brown"),
    ),
    DropDownItem<User>(
      title: "Lisa Brown",
      subtitle: "Data Analyst",
      model: User(10, "Lisa Brown"),
    ),
    DropDownItem<User>(
      title: "Lisa Brown",
      subtitle: "Data Analyst",
      model: User(11, "Lisa Brown"),
    )
  ];
}
