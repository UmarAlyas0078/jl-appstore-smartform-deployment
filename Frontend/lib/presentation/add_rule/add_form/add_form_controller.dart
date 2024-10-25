import 'package:get/get.dart';
import 'package:smart_form_deployment/data/api/request/get_company_form_request.dart';
import 'package:smart_form_deployment/domain/entity/company_form_entity.dart';
import 'package:smart_form_deployment/domain/usecase/get_company_form_use_case.dart';

import '../../widgets/common/snack_bar.dart';
import '../../widgets/indicator/loading_indicator_widget.dart';

class AddFormController extends GetxController {
  final GetCompanyFormUseCase getCompanyFormUseCase;

  AddFormController({required this.getCompanyFormUseCase});

  var formList = RxList<CompanyFormEntity>();
  var pageSize = 10.obs;
  var totalItems = 0.obs;
  var isSelectAll = false.obs;

  CompanyFormEntity get companyForm => CompanyFormEntity(
          formId: 0,
          name: 'CD51 Asset Information',
          industry: 'Air Conditioning & Refrigerator',
          isAsset: false,
          isVisit: false,
          type: 'Assets / Visit',
          showOnEntities: [
            ShowOnEntity(id: 0, name: 'Accept'),
            ShowOnEntity(id: 1, name: 'Travel'),
          ]);

  Future<void> requestGetForms({required int page, required int pSize}) async {
    final request = GetCompanyFormRequest(
      pageIndex: page,
      pageSize: pSize,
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
