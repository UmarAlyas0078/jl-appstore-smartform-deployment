import 'package:json_annotation/json_annotation.dart';

part 'delete_form_rule_response.g.dart';

@JsonSerializable(explicitToJson: true)
class DeleteFormRuleResponse {
  @JsonKey(name: 'Data')
  final DeleteFormRuleFlag data;

  @JsonKey(name: 'Error')
  final String error;

  DeleteFormRuleResponse({required this.data, required this.error});

  factory DeleteFormRuleResponse.fromJson(Map<String, dynamic> json) =>
      _$DeleteFormRuleResponseFromJson(json);
}

@JsonSerializable()
class DeleteFormRuleFlag {
  @JsonKey(name: 'IsDeleted')
  final bool isDeleted;

  DeleteFormRuleFlag({required this.isDeleted});

  factory DeleteFormRuleFlag.fromJson(Map<String, dynamic> json) =>
      _$DeleteFormRuleFlagFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteFormRuleFlagToJson(this);
}
