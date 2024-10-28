// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delete_form_rule_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeleteFormRuleResponse _$DeleteFormRuleResponseFromJson(
        Map<String, dynamic> json) =>
    DeleteFormRuleResponse(
      data: DeleteFormRuleFlag.fromJson(json['Data'] as Map<String, dynamic>),
      error: json['Error'] as String,
    );

Map<String, dynamic> _$DeleteFormRuleResponseToJson(
        DeleteFormRuleResponse instance) =>
    <String, dynamic>{
      'Data': instance.data.toJson(),
      'Error': instance.error,
    };

DeleteFormRuleFlag _$DeleteFormRuleFlagFromJson(Map<String, dynamic> json) =>
    DeleteFormRuleFlag(
      isDeleted: json['IsDeleted'] as bool,
    );

Map<String, dynamic> _$DeleteFormRuleFlagToJson(DeleteFormRuleFlag instance) =>
    <String, dynamic>{
      'IsDeleted': instance.isDeleted,
    };
