import 'package:equatable/equatable.dart';
import 'package:smart_form_deployment/domain/entity/company_form_entity.dart';

class RuleEntity extends Equatable {
  final int? id;
  final String? name;
  final int? customerId;
  final String? customerName;
  final String? siteName;
  final int? siteId;
  final int? assetClassId;
  final String? assetClassName;
  final List<JobTypeEntity>? jobTypes;
  final List<JobTypeEntity>? trades;
  final List<CompanyFormEntity>? forms;

  const RuleEntity({
    this.id,
    this.name,
    this.customerId,
    this.customerName,
    this.siteName,
    this.siteId,
    this.assetClassId,
    this.assetClassName,
    this.jobTypes,
    this.trades,
    this.forms,
  });

  RuleEntity copyWith({
    int? id,
    String? name,
    int? customerId,
    String? customerName,
    String? siteName,
    int? siteId,
    int? assetClassId,
    String? assetClassName,
    List<JobTypeEntity>? jobTypes,
    List<JobTypeEntity>? trades,
    List<CompanyFormEntity>? forms,
  }) =>
      RuleEntity(
        id: id ?? this.id,
        name: name ?? this.name,
        customerId: customerId ?? this.customerId,
        customerName: customerName ?? this.customerName,
        siteName: siteName ?? this.siteName,
        siteId: siteId ?? this.siteId,
        assetClassId: assetClassId ?? this.assetClassId,
        assetClassName: assetClassName ?? this.assetClassName,
        jobTypes: jobTypes ?? this.jobTypes,
        trades: trades ?? this.trades,
        forms: forms ?? this.forms,
      );

  @override
  List<Object?> get props => [
        id,
        name,
        customerId,
        customerName,
        siteId,
        siteName,
        assetClassId,
        assetClassName,
        jobTypes,
        trades,
        forms,
      ];
}

class JobTypeEntity {
  int? id;
  String? name;
  String? uniqueId;

  JobTypeEntity({
    this.id,
    this.name,
    this.uniqueId,
  });

  JobTypeEntity copyWith({
    int? id,
    String? name,
    String? uniqueId,
  }) =>
      JobTypeEntity(
        id: id ?? this.id,
        name: name ?? this.name,
        uniqueId: uniqueId ?? this.uniqueId,
      );
}
