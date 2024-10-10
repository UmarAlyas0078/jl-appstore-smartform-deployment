import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()
class SearchPartLibraryResponse {
  @JsonKey(name: 'Id')
  final int id;

  @JsonKey(name: 'Description')
  final String description;

  @JsonKey(name: 'IsDefault')
  final bool isDefault;

  @JsonKey(name: 'IsActive')
  final bool isActive;

  @JsonKey(name: 'IsSystemLibrary')
  final bool isSystemLibrary;

  SearchPartLibraryResponse({
    required this.id,
    required this.description,
    required this.isDefault,
    required this.isActive,
    required this.isSystemLibrary,
  });

  factory SearchPartLibraryResponse.fromJson(Map<String, dynamic> json) {
    return SearchPartLibraryResponse(
      id: json['Id'] as int,
      description: json['Description'] as String,
      isDefault: json['IsDefault'] as bool,
      isActive: json['IsActive'] as bool,
      isSystemLibrary: json['IsSystemLibrary'] as bool,
    );
  }
}
