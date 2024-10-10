import 'package:json_annotation/json_annotation.dart';

part 'log_out_request.g.dart'; // Add this line

@JsonSerializable()
class LogoutRequest {
  @JsonKey(name: 'userId')
  final String userId;

  LogoutRequest({required this.userId});

  // Add these factory and method declarations
  factory LogoutRequest.fromJson(Map<String, dynamic> json) =>
      _$LogoutRequestFromJson(json);

  Map<String, dynamic> toJson() => _$LogoutRequestToJson(this);
}
