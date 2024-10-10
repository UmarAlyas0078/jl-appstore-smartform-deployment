import 'package:json_annotation/json_annotation.dart';
part 'send_email_request.g.dart';

@JsonSerializable(explicitToJson: true)
class SendEmailRequest {
  @JsonKey(name: 'recipient')
  final String recipient;
  @JsonKey(name: 'subject')
  final String subject;
  @JsonKey(name: 'body')
  final String body;

  SendEmailRequest({
    required this.recipient,
    required this.subject,
    required this.body,
  });

  Map<String, dynamic> toJson() => _$SendEmailRequestToJson(this);
}
