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
