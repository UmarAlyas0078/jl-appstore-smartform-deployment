import 'package:direct_sale/data/api/response/seach_part_library_response.dart';

abstract class PartLibraryDataSource {
  Future<List<SearchPartLibraryResponse>?> getPartsLibrary();
}
