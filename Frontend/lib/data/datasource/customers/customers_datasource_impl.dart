import 'package:dio/dio.dart';
import 'package:direct_sale/data/api/request/create_site_request.dart';
import 'package:direct_sale/data/api/response/customer_tags_response.dart';
import 'package:direct_sale/data/api/response/customer_type_response.dart';
import '../../api/api_client/api_client_type.dart';
import '../../api/response/create_customer_response.dart';
import '../../api/response/create_site_response.dart';
import '../../api/response/search_customer_response.dart';
import '../../api/response/error_response.dart';
import 'customers_datasource.dart';

class CustomersDataSourceImpl implements CustomersDatasource {
  final APIClientType apiClient;

  CustomersDataSourceImpl({required this.apiClient});

  @override
  Future<List<SearchCustomerResponse>?> fetchCustomers(String searchTerm) async {
    try {
      final response = await apiClient.getCustomers(searchTerm);
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<List<CustomerTypeResponse>?> getCustomerTypes() async {
    try {
      final response = await apiClient.getCustomerTypes();
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<List<CustomerTypeResponse>?> getSellingRates() async {
    try {
      final response = await apiClient.getSellingRates();
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<List<CustomerTypeResponse>?> getAccountManagers() async {
    try {
      final response = await apiClient.getAccountManagers();
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<List<CustomerTypeResponse>?> getAreas() async {
    try {
      final response = await apiClient.getAreas();
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<List<CustomerTagsResponse>?> getCustomerTags() async {
    try {
      final response = await apiClient.getCustomerTags();
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<List<CustomerTagsResponse>?> getSiteTags() async {
    try {
      final response = await apiClient.getSiteTags();
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<CreateSiteResponse?> createSite(CreateSiteRequest createSiteRequest) async {
    try {
      final response = await apiClient.createSite(createSiteRequest);
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<CreateCustomerResponse?> createCustomer(CreateSiteRequest createSiteRequest) async {
    try {
      final response = await apiClient.createCustomer(createSiteRequest);
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }
}
