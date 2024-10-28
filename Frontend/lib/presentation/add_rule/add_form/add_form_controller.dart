import 'package:get/get.dart';
import 'package:smart_form_deployment/data/api/request/get_company_form_request.dart';
import 'package:smart_form_deployment/domain/entity/company_form_entity.dart';
import 'package:smart_form_deployment/domain/entity/industry_entity.dart';
import 'package:smart_form_deployment/domain/usecase/get_company_form_use_case.dart';
import 'package:smart_form_deployment/domain/usecase/get_industry_use_case.dart';

import '../../widgets/common/snack_bar.dart';
import '../../widgets/indicator/loading_indicator_widget.dart';

class AddFormController extends GetxController {
  final GetCompanyFormUseCase getCompanyFormUseCase;
  final GetIndustryUseCase getIndustryUseCase;

  AddFormController({
    required this.getCompanyFormUseCase,
    required this.getIndustryUseCase,
  });

  var formList = RxList<CompanyFormEntity>();
  var industryList = RxList<IndustryEntity>();
  var pageSize = 10.obs;
  var totalItems = 0.obs;
  var isSelectAll = false.obs;

  Future<void> requestGetIndustries({required String searchFilter}) async {
    final request = BasePagingRequest(
      pageIndex: 1,
      pageSize: 20,
      searchFilter: searchFilter,
    );
    _showLoadingIndicator();
    try {
      final result = await getIndustryUseCase.execute(request);
      industryList.assignAll(result);
      _hideLoadingIndicator();
    } on String catch (error) {
      _hideLoadingIndicator();
      showSnackBar(description: error);
    }
  }

  Future<void> requestGetForms({
    required int page,
    required int pSize,
    required String searchFilter,
  }) async {
    final request = BasePagingRequest(
      pageIndex: page,
      pageSize: pSize,
      searchFilter: searchFilter,
    );
    _showLoadingIndicator();
    try {
      final result = await getCompanyFormUseCase.execute(request);
      pageSize.value = pSize;
      totalItems.value = result.totalForms;
      formList.assignAll(result.companyFormEntities);
      // formList.value = List.generate(
      //   pSize,
      //   (i) => companyForm,
      // );
      _hideLoadingIndicator();
    } on String catch (error) {
      _hideLoadingIndicator();
      showSnackBar(description: error);
    }
  }

  /// Show loading indicator
  void _showLoadingIndicator() {
    Future.delayed(const Duration(milliseconds: 100), () async {
      Get.generalDialog(
        pageBuilder: (_, __, ___) {
          return const LoadingIndicatorWidget();
        },
        transitionDuration: const Duration(),
      );
    });
  }

  /// Hide loading indicator
  void _hideLoadingIndicator() {
    Get.back();
  }

  void setSelectedForm({required selected, required int index}) {
    formList[index].isCheck = selected;
    formList.refresh();
  }

  void toggleSelectAll({required bool? selectAll}) {
    isSelectAll.value = selectAll ?? false;
    for (var item in formList) {
      item.isCheck = isSelectAll.value;
    }
  }
}
