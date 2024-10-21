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

  CompanyFormEntity({
    this.formId,
    this.uniqueId,
    this.name,
    this.type,
    this.reviewUrl,
    this.isAsset,
    this.isVisit,
    this.industry,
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
      );
}
