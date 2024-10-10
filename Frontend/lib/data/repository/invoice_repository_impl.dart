import 'package:direct_sale/data/api/request/create_invoice_request.dart';
import 'package:direct_sale/domain/entity/invoice_data_entity.dart';
import 'package:direct_sale/data/api/request/invoice_detail_request.dart';
import 'package:direct_sale/data/api/request/invoice_update_address_request.dart';
import 'package:direct_sale/data/api/request/find_all_invoices_request.dart';
import 'package:direct_sale/data/mapper/invoice_mapper_extension.dart';
import 'package:direct_sale/domain/entity/all_invoice_entity.dart';
import 'package:direct_sale/domain/entity/invoice_detail_entity.dart';
import 'package:direct_sale/domain/entity/nominal_code_entity.dart';

import '../../app/utils/app_connectivity.dart';
import '../../domain/entity/error_entity.dart';
import '../../domain/entity/invoice_entity.dart';
import '../../domain/entity/invoice_update_address_entity.dart';
import '../../domain/entity/nominal_code_update_entity.dart';
import '../../domain/repositories/invoice_repository.dart';
import '../api/request/invoice_update_request.dart';
import '../api/request/update_nominal_code_request.dart';
import '../api/response/error_response.dart';
import '../datasource/invoice/invoice_datasource.dart';
import '../mapper/exception_mapper.dart';
import '../mapper/invoice_mapper.dart';

class InvoiceRepositoryImpl implements InvoiceRepository {
  InvoiceRepositoryImpl({required this.dataSource});

  final InvoiceDatasource dataSource;

  @override
  Future<InvoiceEntity> downloadInvoice(String invoiceId) async {
    if (await AppConnectivity.instance.isInternetAvailable()) {
      //try {
      final response = await dataSource.downloadInvoice(invoiceId);
      if (response == null || response.bytes == null) {
        throw BaseErrorEntity.noData();
      } else {
        return InvoiceEntity(bytes: response.bytes!);
      }
      // } on BaseErrorResponse catch (error) {
      //   throw ExceptionMapper.toBaseErrorEntity(error);
      // }
    } else {
      throw BaseErrorEntity.noNetworkError();
    }
  }

  @override
  Future<InvoiceEntity> printInvoice(String invoiceId) async {
    if (await AppConnectivity.instance.isInternetAvailable()) {
      try {
        final response = await dataSource.printInvoice(invoiceId);
        if (response == null || response.bytes == null) {
          throw BaseErrorEntity.noData();
        } else {
          return InvoiceEntity(bytes: response.bytes!);
        }
      } on BaseErrorResponse catch (error) {
        throw ExceptionMapper.toBaseErrorEntity(error);
      }
    } else {
      throw BaseErrorEntity.noNetworkError();
    }
  }

  @override
  Future<InvoiceEntity> exportCSV(
    FindAllInvoicesRequest request,
  ) async {
    if (await AppConnectivity.instance.isInternetAvailable()) {
      try {
        final response = await dataSource.exportCSV(request);
        if (response == null || response.bytes == null) {
          throw BaseErrorEntity.noData();
        } else {
          return InvoiceEntity(bytes: response.bytes!);
        }
      } on BaseErrorResponse catch (error) {
        throw ExceptionMapper.toBaseErrorEntity(error);
      }
    } else {
      throw BaseErrorEntity.noNetworkError();
    }
  }

  @override
  Future<InvoiceDetailEntity> getInvoiceDetailResponse(
    InvoiceDetailRequest request,
  ) async {
    if (await AppConnectivity.instance.isInternetAvailable()) {
      try {
        final invoiceResponse = await dataSource.getInvoiceDetailResponse(
          InvoiceDetailRequest(searchTerm: request.searchTerm),
        );
        if (invoiceResponse == null) throw BaseErrorEntity.noData();
        return invoiceResponse.toEntity();
      } on BaseErrorResponse catch (error) {
        throw ExceptionMapper.toBaseErrorEntity(error);
      }
    } else {
      throw BaseErrorEntity.noNetworkError();
    }
  }

  @override
  Future<InvoiceUpdateAddressEntity?> invoiceUpdateAddress(
      InvoiceUpdateAddressRequest request) async {
    if (await AppConnectivity.instance.isInternetAvailable()) {
      try {
        final invoiceResponse = await dataSource.invoiceUpdateAddress(request);
        if (invoiceResponse == null) throw BaseErrorEntity.noData();
        return invoiceResponse.toEntity();
      } on BaseErrorResponse catch (error) {
        throw ExceptionMapper.toBaseErrorEntity(error);
      }
    } else {
      throw BaseErrorEntity.noNetworkError();
    }
  }

  @override
  Future<InvoiceUpdateAddressEntity?> invoiceUpdate(InvoiceUpdateRequest request) async {
    if (await AppConnectivity.instance.isInternetAvailable()) {
      try {
        final invoiceResponse = await dataSource.invoiceUpdate(request);
        if (invoiceResponse == null) throw BaseErrorEntity.noData();
        return invoiceResponse.toEntity();
      } on BaseErrorResponse catch (error) {
        throw ExceptionMapper.toBaseErrorEntity(error);
      }
    } else {
      throw BaseErrorEntity.noNetworkError();
    }
  }

  @override
  Future<List<NominalCodeEntity>?> getNominalCode() async {
    if (await AppConnectivity.instance.isInternetAvailable()) {
      try {
        final invoiceResponse = await dataSource.getNominalCode();
        if (invoiceResponse == null) throw BaseErrorEntity.noData();
        return invoiceResponse.map((e) => e.toEntity()).toList();
      } on BaseErrorResponse catch (error) {
        throw ExceptionMapper.toBaseErrorEntity(error);
      }
    } else {
      throw BaseErrorEntity.noNetworkError();
    }
  }

  @override
  Future<NominalCodeUpdateEntity?> updateNominalCode(
    UpdateNominalCodeRequest updateNominalCodeRequest,
    String invoiceLineId,
  ) async {
    if (await AppConnectivity.instance.isInternetAvailable()) {
      try {
        final updateNominalCodeResponse = await dataSource.updateNominalCode(
          updateNominalCodeRequest,
          invoiceLineId,
        );
        if (updateNominalCodeResponse == null) throw BaseErrorEntity.noData();
        return updateNominalCodeResponse.toEntity();
      } on BaseErrorResponse catch (error) {
        throw ExceptionMapper.toBaseErrorEntity(error);
      }
    } else {
      throw BaseErrorEntity.noNetworkError();
    }
  }

  @override
  Future<InvoiceDataEntity?> createInvoice(CreateInvoiceRequest createInvoiceRequest) async {
    if (await AppConnectivity.instance.isInternetAvailable()) {
      try {
        final response = await dataSource.createInvoice(createInvoiceRequest);
        if (response == null) {
          throw BaseErrorEntity.noData();
        } else {
          return InvoiceDataEntity(
              accountNumber: response.accountNumber,
              address1: response.address1,
              address2: response.address2,
              address3: response.address3,
              address4: response.address4,
              addressName: response.addressName,
              customerId: response.customerId,
              customerName: response.customerName,
              dateRaised: response.dateRaised,
              deliveryLocation: response.deliveryLocation,
              description: response.description,
              discountAmount: response.discountAmount,
              invoiceHeader: response.invoiceHeader,
              invoiceTo: response.invoiceTo,
              notes: response.notes,
              raisedBy: response.raisedBy,
              siteId: response.siteId,
              siteName: response.siteName,
              subtotal: response.subtotal,
              terms: response.terms,
              totalExcludeVAT: response.totalExcludeVAT,
              vatAmount: response.vatAmount,
              uniqueId: response.uniqueId,
              tenantId: response.tenantId,
              userId: response.userId,
              postcode: response.postcode,
              createdAt: response.createdAt,
              updatedAt: response.updatedAt,
              deleted: response.deleted,
              version: response.version,
              autoId: response.autoId,
              customerAddress1: response.customerAddress1,
              customerAddress2: response.customerAddress2,
              customerAddress3: response.customerAddress3,
              customerAddress4: response.customerAddress4,
              customerPostcode: response.customerPostcode,
              siteAddress1: response.siteAddress1,
              siteAddress2: response.siteAddress2,
              siteAddress3: response.siteAddress3,
              siteAddress4: response.siteAddress4,
              sitePostcode: response.sitePostcode,
              invoiceNumber: response.invoiceNumber);
        }
      } on BaseErrorResponse catch (error) {
        throw ExceptionMapper.toBaseErrorEntity(error);
      }
    } else {
      throw BaseErrorEntity.noNetworkError();
    }
  }

  @override
  Future<AllInvoicePagingEntity> findAllInvoices(
    FindAllInvoicesRequest request,
  ) async {
    if (await AppConnectivity.instance.isInternetAvailable()) {
      try {
        final response = await dataSource.findAllInvoices(request);
        if (response?.data == null) {
          throw BaseErrorEntity.noData();
        } else {
          final allInvoices =
              response?.data?.map((e) => InvoiceMapper.toAllInvoiceEntity(response: e)).toList();
          return AllInvoicePagingEntity(
            allInvoiceEntity: allInvoices ?? [],
            totalInvoices: response?.total ?? 0,
          );
        }
      } on BaseErrorResponse catch (error) {
        throw ExceptionMapper.toBaseErrorEntity(error);
      }
    } else {
      throw BaseErrorEntity.noNetworkError();
    }
  }

  @override
  Future<bool> deleteInvoice(String invoiceId) async {
    if (await AppConnectivity.instance.isInternetAvailable()) {
      try {
        final response = await dataSource.deleteInvoice(invoiceId);
        if (response == null || response.uniqueId == null) return false;
        return true;
      } on BaseErrorResponse catch (error) {
        throw ExceptionMapper.toBaseErrorEntity(error);
      }
    } else {
      throw BaseErrorEntity.noNetworkError();
    }
  }

  @override
  Future<bool> sendEmailInvoice(Map<String, dynamic> request) async {
    if (await AppConnectivity.instance.isInternetAvailable()) {
      try {
        final response = await dataSource.sendEmailInvoice(request);
        if (response == null) return false;
        return response;
      } on BaseErrorResponse catch (error) {
        throw ExceptionMapper.toBaseErrorEntity(error);
      }
    } else {
      throw BaseErrorEntity.noNetworkError();
    }
  }
}
