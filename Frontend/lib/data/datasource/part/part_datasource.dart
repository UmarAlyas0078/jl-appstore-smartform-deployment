import 'package:direct_sale/data/api/response/search_part_response.dart';

abstract class PartDataSource {
  Future<List<SearchPartResponse>?> getParts(String partLibraryId);
}
