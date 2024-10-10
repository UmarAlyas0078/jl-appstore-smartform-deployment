import 'package:direct_sale/data/mapper/site_mapper.dart';
import 'package:direct_sale/domain/entity/site_entity.dart';
import 'package:direct_sale/domain/repositories/site_repository.dart';

import '../../domain/entity/error_entity.dart';
import '../api/response/error_response.dart';
import '../datasource/site/site_datasource.dart';
import '../mapper/exception_mapper.dart';

class SiteRepositoryImpl implements SiteRepository {
  final SiteDataSource dataSource;

  SiteRepositoryImpl({required this.dataSource});

  @override
  Future<List<SiteEntity?>> getSites(
      String customerId, String searchFilter) async {
    try {
      final response = await dataSource.getSites(customerId, searchFilter);
      if (response == null) {
        throw BaseErrorEntity.noData();
      } else {
        final siteList = response
            .map((e) => SiteMapper.fromSiteResponse(response: e))
            .toList();
        return siteList;
      }
    } on BaseErrorResponse catch (error) {
      throw ExceptionMapper.toBaseErrorEntity(error);
    }
  }
}
