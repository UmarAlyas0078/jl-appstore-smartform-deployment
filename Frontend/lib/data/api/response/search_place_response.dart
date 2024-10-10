class SearchPlaceResponse {
  List<PredictionResponse>? predictions;
  String? status;

  SearchPlaceResponse({
    this.predictions,
    this.status,
  });

  factory SearchPlaceResponse.fromJson(Map<String, dynamic> json) =>
      SearchPlaceResponse(
        predictions: json["predictions"] == null
            ? []
            : List<PredictionResponse>.from(json["predictions"]!
            .map((x) => PredictionResponse.fromJson(x))),
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
    "predictions": predictions == null
        ? []
        : List<dynamic>.from(predictions!.map((x) => x.toJson())),
    "status": status,
  };
}

class PredictionResponse {
  String? description;
  List<MatchedSubstringResponse>? matchedSubstrings;
  String? placeId;
  String? reference;
  StructuredFormattingResponse? structuredFormatting;
  List<TermResponse>? terms;
  List<String>? types;

  PredictionResponse({
    this.description,
    this.matchedSubstrings,
    this.placeId,
    this.reference,
    this.structuredFormatting,
    this.terms,
    this.types,
  });

  factory PredictionResponse.fromJson(Map<String, dynamic> json) =>
      PredictionResponse(
        description: json["description"],
        matchedSubstrings: json["matched_substrings"] == null
            ? []
            : List<MatchedSubstringResponse>.from(json["matched_substrings"]!
            .map((x) => MatchedSubstringResponse.fromJson(x))),
        placeId: json["place_id"],
        reference: json["reference"],
        structuredFormatting: json["structured_formatting"] == null
            ? null
            : StructuredFormattingResponse.fromJson(
            json["structured_formatting"]),
        terms: json["terms"] == null
            ? []
            : List<TermResponse>.from(
            json["terms"]!.map((x) => TermResponse.fromJson(x))),
        types: json["types"] == null
            ? []
            : List<String>.from(json["types"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
    "description": description,
    "matched_substrings": matchedSubstrings == null
        ? []
        : List<dynamic>.from(matchedSubstrings!.map((x) => x.toJson())),
    "place_id": placeId,
    "reference": reference,
    "structured_formatting": structuredFormatting?.toJson(),
    "terms": terms == null
        ? []
        : List<dynamic>.from(terms!.map((x) => x.toJson())),
    "types": types == null ? [] : List<dynamic>.from(types!.map((x) => x)),
  };
}

class StructuredFormattingResponse {
  String? mainText;
  List<MatchedSubstringResponse>? mainTextMatchedSubstrings;
  String? secondaryText;

  StructuredFormattingResponse({
    this.mainText,
    this.mainTextMatchedSubstrings,
    this.secondaryText,
  });

  factory StructuredFormattingResponse.fromJson(Map<String, dynamic> json) =>
      StructuredFormattingResponse(
        mainText: json["main_text"],
        mainTextMatchedSubstrings: json["main_text_matched_substrings"] == null
            ? []
            : List<MatchedSubstringResponse>.from(
            json["main_text_matched_substrings"]!
                .map((x) => MatchedSubstringResponse.fromJson(x))),
        secondaryText: json["secondary_text"],
      );

  Map<String, dynamic> toJson() => {
    "main_text": mainText,
    "main_text_matched_substrings": mainTextMatchedSubstrings == null
        ? []
        : List<dynamic>.from(
        mainTextMatchedSubstrings!.map((x) => x.toJson())),
    "secondary_text": secondaryText,
  };
}

class MatchedSubstringResponse {
  int? length;
  int? offset;

  MatchedSubstringResponse({
    this.length,
    this.offset,
  });

  factory MatchedSubstringResponse.fromJson(Map<String, dynamic> json) =>
      MatchedSubstringResponse(
        length: json["length"],
        offset: json["offset"],
      );

  Map<String, dynamic> toJson() => {
    "length": length,
    "offset": offset,
  };
}

class TermResponse {
  int? offset;
  String? value;

  TermResponse({
    this.offset,
    this.value,
  });

  factory TermResponse.fromJson(Map<String, dynamic> json) => TermResponse(
    offset: json["offset"],
    value: json["value"],
  );

  Map<String, dynamic> toJson() => {
    "offset": offset,
    "value": value,
  };
}
