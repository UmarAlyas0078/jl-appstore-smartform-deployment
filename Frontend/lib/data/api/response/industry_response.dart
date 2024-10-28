class IndustryResponse {
  int? id;
  String? name;
  String? uniqueId;

  IndustryResponse({
    this.id,
    this.name,
    this.uniqueId,
  });

  factory IndustryResponse.fromJson(Map<String, dynamic> json) =>
      IndustryResponse(
        id: json["Id"],
        name: json["Name"],
        uniqueId: json["UniqueId"],
      );
}
