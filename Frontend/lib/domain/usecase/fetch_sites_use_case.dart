import 'package:direct_sale/data/api/request/search_site_request.dart';
import 'package:direct_sale/domain/entity/site_entity.dart';
import 'package:direct_sale/domain/repositories/site_repository.dart';

import '../entity/error_entity.dart';
import 'base_usecase.dart';

class FetchSitesUseCase
    implements ParamUseCase<List<SiteEntity?>, SearchSiteRequest> {
  final SiteRepository repository;

  FetchSitesUseCase({required this.repository});

  @override
  Future<List<SiteEntity?>> execute(SearchSiteRequest request) async {
    try {
      final sites =
          await repository.getSites(request.customerId, request.searchFilter);
      return sites;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
