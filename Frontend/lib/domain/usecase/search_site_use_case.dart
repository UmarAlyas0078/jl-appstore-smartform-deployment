import 'package:smart_form_deployment/domain/entity/site_entity.dart';
import 'package:smart_form_deployment/domain/repositories/site_repository.dart';

import '../entity/error_entity.dart';
import 'base_usecase.dart';

class SearchSiteUseCase extends ParamUseCase<List<SiteEntity>, String> {
  final SiteRepository siteRepository;

  SearchSiteUseCase({required this.siteRepository});

  @override
  Future<List<SiteEntity>> execute(String params) async {
    try {
      final result = await siteRepository.getSiteList(params);
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
