import 'package:json_annotation/json_annotation.dart';

part 'invoice_update_version_response.g.dart';

@JsonSerializable()
class InvoiceUpdateVersionResponse {
  @JsonKey(name: 'type')
  final String type;

  @JsonKey(name: 'data')
  final List<int> data;

  InvoiceUpdateVersionResponse({required this.type, required this.data});

  factory InvoiceUpdateVersionResponse.fromJson(Map<String, dynamic> json) =>
      _$InvoiceUpdateVersionResponseFromJson(json);

}
