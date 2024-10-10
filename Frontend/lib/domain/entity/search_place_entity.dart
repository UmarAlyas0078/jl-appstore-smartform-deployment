class SearchPlaceEntity {
  List<PredictionEntity> predictions;
  String? status;

  SearchPlaceEntity({
    required this.predictions,
    this.status,
  });

  SearchPlaceEntity copyWith({
    List<PredictionEntity>? predictions,
    String? status,
  }) =>
      SearchPlaceEntity(
        predictions: predictions ?? this.predictions,
        status: status ?? this.status,
      );
}

class PredictionEntity {
  String? description;
  List<MatchedSubstringEntity> matchedSubstrings;
  String? placeId;
  String? reference;
  StructuredFormattingEntity? structuredFormatting;
  List<TermEntity> terms;
  List<String> types;

  PredictionEntity({
    this.description,
    required this.matchedSubstrings,
    this.placeId,
    this.reference,
    this.structuredFormatting,
    required this.terms,
    required this.types,
  });

  PredictionEntity copyWith({
    String? description,
    List<MatchedSubstringEntity>? matchedSubstrings,
    String? placeId,
    String? reference,
    StructuredFormattingEntity? structuredFormatting,
    List<TermEntity>? terms,
    List<String>? types,
  }) =>
      PredictionEntity(
        description: description ?? this.description,
        matchedSubstrings: matchedSubstrings ?? this.matchedSubstrings,
        placeId: placeId ?? this.placeId,
        reference: reference ?? this.reference,
        structuredFormatting: structuredFormatting ?? this.structuredFormatting,
        terms: terms ?? this.terms,
        types: types ?? this.types,
      );
}

class MatchedSubstringEntity {
  int? length;
  int? offset;

  MatchedSubstringEntity({
    this.length,
    this.offset,
  });

  MatchedSubstringEntity copyWith({
    int? length,
    int? offset,
  }) =>
      MatchedSubstringEntity(
        length: length ?? this.length,
        offset: offset ?? this.offset,
      );
}

class StructuredFormattingEntity {
  String? mainText;
  List<MatchedSubstringEntity> mainTextMatchedSubstrings;
  String? secondaryText;

  StructuredFormattingEntity({
    this.mainText,
    required this.mainTextMatchedSubstrings,
    this.secondaryText,
  });

  StructuredFormattingEntity copyWith({
    String? mainText,
    List<MatchedSubstringEntity>? mainTextMatchedSubstrings,
    String? secondaryText,
  }) =>
      StructuredFormattingEntity(
        mainText: mainText ?? this.mainText,
        mainTextMatchedSubstrings:
            mainTextMatchedSubstrings ?? this.mainTextMatchedSubstrings,
        secondaryText: secondaryText ?? this.secondaryText,
      );
}

class TermEntity {
  int? offset;
  String? value;

  TermEntity({
    this.offset,
    this.value,
  });

  TermEntity copyWith({
    int? offset,
    String? value,
  }) =>
      TermEntity(
        offset: offset ?? this.offset,
        value: value ?? this.value,
      );
}
