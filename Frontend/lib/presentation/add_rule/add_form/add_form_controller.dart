import 'package:get/get.dart';
import 'package:smart_form_deployment/data/api/request/get_company_form_request.dart';
import 'package:smart_form_deployment/domain/entity/company_form_entity.dart';
import 'package:smart_form_deployment/domain/usecase/get_company_form_use_case.dart';

class AddFormController extends GetxController {
  final GetCompanyFormUseCase getCompanyFormUseCase;

  AddFormController({required this.getCompanyFormUseCase});

  var formList = RxList<CompanyFormEntity>();
  var pageSize = 10.obs;
  var totalItems = 100.obs;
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

  @override
  void onInit() {
    super.onInit();
    formList.value = List.generate(
      10,
      (i) => companyForm,
    );
  }

  void requestGetForms({required int page, required int pSize}) async {
    final request = GetCompanyFormRequest(
      pageIndex: page,
      pageSize: pSize,
    );
    final result = await getCompanyFormUseCase.execute(request);
    pageSize.value = pSize;
    totalItems.value = result.totalForms;
    formList.assignAll(result.companyFormEntities);
    formList.value = List.generate(
      pSize,
      (i) => companyForm,
    );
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
