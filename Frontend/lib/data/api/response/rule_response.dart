class RuleResponse {
  bool success;

  RuleResponse({required this.success});

  factory RuleResponse.fromJson(Map<String, dynamic> json) => RuleResponse(
        success: json["success"],
      );
}
