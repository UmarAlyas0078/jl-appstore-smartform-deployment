class CompanyFormResponse {
  int? formId;
  String? uniqueId;
  String? name;
  String? type;
  String? reviewUrl;
  bool? isAsset;
  bool? isVisit;
  String? industry;

  CompanyFormResponse({
    this.formId,
    this.uniqueId,
    this.name,
    this.type,
    this.reviewUrl,
    this.isAsset,
    this.isVisit,
    this.industry,
  });

  factory CompanyFormResponse.fromJson(Map<String, dynamic> json) =>
      CompanyFormResponse(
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
