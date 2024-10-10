// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_email_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendEmailRequest _$SendEmailRequestFromJson(Map<String, dynamic> json) =>
    SendEmailRequest(
      recipient: json['recipient'] as String,
      subject: json['subject'] as String,
      body: json['body'] as String,
    );

Map<String, dynamic> _$SendEmailRequestToJson(SendEmailRequest instance) =>
    <String, dynamic>{
      'recipient': instance.recipient,
      'subject': instance.subject,
      'body': instance.body,
    };
