class CompanyFormResponse {
  bool success;

  CompanyFormResponse({required this.success});

  factory CompanyFormResponse.fromJson(Map<String, dynamic> json) =>
      CompanyFormResponse(
        success: json["success"],
      );
}
