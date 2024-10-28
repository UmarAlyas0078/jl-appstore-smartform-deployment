class CustomerTagsEntity {
  final String? id;
  final String? title;
  final String? tagAssociationsStr;
  final String? tagId;
  var isSelected = false;

  CustomerTagsEntity({
    required this.title,
    required this.id,
    required this.tagAssociationsStr,
    required this.tagId,
    this.isSelected = false,
  });
}
