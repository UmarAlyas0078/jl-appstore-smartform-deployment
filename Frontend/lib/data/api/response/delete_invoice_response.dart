import 'package:json_annotation/json_annotation.dart';

part 'delete_invoice_response.g.dart';

@JsonSerializable()
class DeleteInvoiceResponse {
  @JsonKey(name: 'uniqueId')
  final String? uniqueId;

  DeleteInvoiceResponse({this.uniqueId});

  factory DeleteInvoiceResponse.fromJson(Map<String, dynamic> json) =>
      _$DeleteInvoiceResponseFromJson(json);
}
