class CompanyFormRequest {
  int? id;
  int? ruleId;
  int? formId;
  bool? isRequiredOnAsset;
  bool? isRequiredOnVisit;
  List<String>? showOns;

  CompanyFormRequest({
    this.id,
    this.ruleId,
    this.formId,
    this.isRequiredOnAsset,
    this.isRequiredOnVisit,
    this.showOns,
  });

  // Factory method to create an instance from JSON
  factory CompanyFormRequest.fromJson(Map<String, dynamic> json) =>
      CompanyFormRequest(
        id: json["Id"],
        ruleId: json["RuleId"],
        formId: json["FormId"],
        isRequiredOnAsset: json["IsRequiredOnAsset"],
        isRequiredOnVisit: json["IsRequiredOnVisit"],
        showOns: json["ShowOns"] == null
            ? []
            : List<String>.from(json["ShowOns"].map((x) => x)),
      );

  // Method to convert an instance to JSON
  Map<String, dynamic> toJson() => {
        "Id": id,
        "RuleId": ruleId,
        "FormId": formId,
        "IsRequiredOnAsset": isRequiredOnAsset,
        "IsRequiredOnVisit": isRequiredOnVisit,
        "ShowOns":
            showOns == null ? [] : List<dynamic>.from(showOns!.map((x) => x)),
      };
}
