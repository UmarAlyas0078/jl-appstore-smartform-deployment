import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:direct_sale/data/api/request/find_all_invoices_request.dart';
import 'package:direct_sale/data/api/response/base_response.dart';
import 'package:direct_sale/data/api/response/delete_invoice_response.dart';
import 'package:direct_sale/data/api/response/find_all_invoices_response.dart';
import 'package:direct_sale/data/api/response/invoice_response.dart';
import 'package:direct_sale/di/client_module.dart';

import '../../api/api_client/api_client_type.dart';
import '../../api/request/create_invoice_request.dart';
import '../../api/request/invoice_detail_request.dart';
import '../../api/request/invoice_update_address_request.dart';
import '../../api/request/invoice_update_request.dart';
import '../../api/request/update_nominal_code_request.dart';
import '../../api/response/error_response.dart';
import '../../api/response/invoice_data_response.dart';
import '../../api/response/invoice_detail_response.dart';
import '../../api/response/invoice_update_address_response.dart';
import '../../api/response/nominal_code_response.dart';
import '../../api/response/nominal_code_update_response.dart';
import 'invoice_datasource.dart';

class InvoiceDataSourceImp with ClientModule implements InvoiceDatasource {
  InvoiceDataSourceImp(
      {required this.apiClient});

  @override
  final APIClientType apiClient;

  @override
  Future<InvoiceResponse?> downloadInvoice(String invoiceId) async {
    try {
      final response = await apiClient.printInvoice(invoiceId);
      Uint8List pdfBytes = Uint8List.fromList(response.data);

      return InvoiceResponse(bytes: pdfBytes);
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<InvoiceResponse?> printInvoice(String invoiceId) async {
    try {
      final response = await apiClient.printInvoice(invoiceId);
      Uint8List pdfBytes = Uint8List.fromList(response.data);

      return InvoiceResponse(bytes: pdfBytes);
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<InvoiceResponse?> exportCSV(
    FindAllInvoicesRequest request,
  ) async {
    try {
      final response = await apiClient.exportCSV(
        request.toQueryParameters(),
      );
      Uint8List pdfBytes = Uint8List.fromList(response.data);

      return InvoiceResponse(bytes: pdfBytes);
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<InvoiceDataResponse?> createInvoice(
      CreateInvoiceRequest request) async {
    try {
      final json = await apiClient.createInvoice(request);
      return json.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<InvoiceDetailResponse?> getInvoiceDetailResponse(
      InvoiceDetailRequest request) async {
    try {
      final json = await apiClient.getInvoiceDetailResponse(request.searchTerm);
      return json.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<InvoiceUpdateAddressResponse?> invoiceUpdateAddress(
      InvoiceUpdateAddressRequest request) async {
    try {
      final response =
          await apiClient.invoiceUpdateAddress(request.invoiceId, request);
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<InvoiceUpdateAddressResponse?> invoiceUpdate(
      InvoiceUpdateRequest request) async {
    try {
      final response =
          await apiClient.invoiceAddress(request.uniqueId, request);
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<List<NominalCodeResponse>?> getNominalCode() async {
    try {
      final response = await apiClient.getNominalCode();
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<NominalCodeUpdateResponse?> updateNominalCode(
      UpdateNominalCodeRequest request, String invoiceLineId) async {
    try {
      final response =
          await apiClient.updateNominalCode(invoiceLineId, request);
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<BasePagingResponse<FindAllInvoicesResponse>?> findAllInvoices(
    FindAllInvoicesRequest request,
  ) async {
    try {
      final response = await apiClient.findAllInvoices(
        request.toQueryParameters(),
      );
      return response;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<DeleteInvoiceResponse?> deleteInvoice(String invoiceId) async {
    try {
      final response = await apiClient.deleteInvoice(invoiceId);
      return response;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<bool?> sendEmailInvoice(Map<String, dynamic> request) async {
    try {
      final response = await apiClient.sendEmailInvoice(request['invoiceId'], request['param']);
      return response.data != null && response.data!.isNotEmpty;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }
}
