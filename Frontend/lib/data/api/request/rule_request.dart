import 'package:smart_form_deployment/data/api/request/company_form_request.dart';

class RuleRequest {
  int? id;
  String? name;
  int? customerId;
  int? siteId;
  List<CompanyFormRequest>? forms;
  List<String>? tradeGuids;
  List<int>? jobTypeIds;
  List<int>? assetClassId;
  bool isEdit;

  RuleRequest({
    this.id,
    this.name,
    this.customerId,
    this.siteId,
    this.forms,
    this.tradeGuids,
    this.jobTypeIds,
    this.assetClassId,
    this.isEdit = false,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};

    if (id != null) {
      data["Id"] = id;
    }
    if (name != null) {
      data["Name"] = name;
    }
    if (customerId != null) {
      data["CustomerId"] = customerId;
    }
    if (siteId != null) {
      data["SiteId"] = siteId;
    }
    data["Forms"] = forms == null
        ? []
        : List<dynamic>.from(forms!.map((x) => x.toJson()));
    data["TradeGuids"] = tradeGuids == null
        ? []
        : List<dynamic>.from(tradeGuids!.map((x) => x));
    data["JobTypeIds"] = jobTypeIds == null
        ? []
        : List<dynamic>.from(jobTypeIds!.map((x) => x));
    data["AssetClassId"] = assetClassId == null
        ? []
        : List<dynamic>.from(assetClassId!.map((x) => x));

    return data;
  }
}
