import 'package:smart_form_deployment/data/api/request/company_form_request.dart';

class RuleRequest {
  int? id;
  String? name;
  int? customerId;
  int? siteId;
  List<CompanyFormRequest>? forms;
  List<String>? tradeGuids;
  List<int>? jobTypeIds;
  int? assetClassId;

  RuleRequest({
    this.id,
    this.name,
    this.customerId,
    this.siteId,
    this.forms,
    this.tradeGuids,
    this.jobTypeIds,
    this.assetClassId,
  });

  Map<String, dynamic> toJson() => {
        "Id": id,
        "Name": name,
        "CustomerId": customerId,
        "SiteId": siteId,
        "Forms": forms == null
            ? []
            : List<dynamic>.from(forms!.map((x) => x.toJson())),
        "TradeGuids": tradeGuids == null
            ? []
            : List<dynamic>.from(tradeGuids!.map((x) => x)),
        "JobTypeIds": jobTypeIds == null
            ? []
            : List<dynamic>.from(jobTypeIds!.map((x) => x)),
        "AssetClassId": assetClassId,
      };
}
