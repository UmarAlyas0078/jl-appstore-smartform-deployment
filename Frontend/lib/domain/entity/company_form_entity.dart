class CompanyFormPagingEntity {
  final List<CompanyFormEntity> companyFormEntities;
  final int totalForms;

  CompanyFormPagingEntity({
    required this.companyFormEntities,
    required this.totalForms,
  });
}

class CompanyFormEntity {
  int? formId;
  String? uniqueId;
  String? name;
  String? type;
  String? reviewUrl;
  bool? isAsset;
  bool? isVisit;
  String? industry;
  List<ShowOnEntity>? showOnEntities;
  bool isCheck;

  bool isValidUrl() {
    return reviewUrl != null && reviewUrl!.isNotEmpty;
  }

  CompanyFormEntity({
    this.formId,
    this.uniqueId,
    this.name,
    this.type,
    this.reviewUrl,
    this.isAsset,
    this.isVisit,
    this.industry,
    this.showOnEntities,
    this.isCheck = false,
  });

  CompanyFormEntity copyWith({
    int? formId,
    String? uniqueId,
    String? name,
    String? type,
    String? reviewUrl,
    bool? isAsset,
    bool? isVisit,
    String? industry,
    List<ShowOnEntity>? showOnEntities,
    bool? isCheck,
  }) =>
      CompanyFormEntity(
        formId: formId ?? this.formId,
        uniqueId: uniqueId ?? this.uniqueId,
        name: name ?? this.name,
        type: type ?? this.type,
        reviewUrl: reviewUrl ?? this.reviewUrl,
        isAsset: isAsset ?? this.isAsset,
        isVisit: isVisit ?? this.isVisit,
        industry: industry ?? this.industry,
        showOnEntities: showOnEntities ?? this.showOnEntities,
        isCheck: isCheck ?? this.isCheck,
      );
}

class ShowOnEntity {
  int id;
  String? name;
  bool selected;

  ShowOnEntity({
    required this.id,
    this.name,
    this.selected = false,
  });

  ShowOnEntity copyWith({
    int? id,
    String? name,
    bool? selected,
  }) =>
      ShowOnEntity(
        id: id ?? this.id,
        name: name ?? this.name,
        selected: selected ?? this.selected,
      );
}
