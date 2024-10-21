class DeleteCompanyFormResponse {
  bool success;

  DeleteCompanyFormResponse({required this.success});

  factory DeleteCompanyFormResponse.fromJson(Map<String, dynamic> json) =>
      DeleteCompanyFormResponse(
        success: json["success"],
      );
}
