class CompanyFormPagingResponse {
  final List<GetCompanyFormResponse>? companyForms;
  final int? totalForms;

  CompanyFormPagingResponse({
    required this.companyForms,
    required this.totalForms,
  });
}

class GetCompanyFormResponse {
  int? formId;
  String? uniqueId;
  String? name;
  String? type;
  String? reviewUrl;
  bool? isAsset;
  bool? isVisit;
  String? industry;

  GetCompanyFormResponse({
    this.formId,
    this.uniqueId,
    this.name,
    this.type,
    this.reviewUrl,
    this.isAsset,
    this.isVisit,
    this.industry,
  });

  factory GetCompanyFormResponse.fromJson(Map<String, dynamic> json) =>
      GetCompanyFormResponse(
        formId: json["FormId"],
        uniqueId: json["UniqueId"],
        name: json["Name"],
        type: json["Type"],
        reviewUrl: json["ReviewUrl"],
        isAsset: json["IsAsset"],
        isVisit: json["IsVisit"],
        industry: json["Industry"],
      );
}
