import 'package:get/get.dart';
import 'package:smart_form_deployment/domain/usecase/get_company_form_use_case.dart';

class AddFormController extends GetxController {
  final GetCompanyFormUseCase getCompanyFormUseCase;

  AddFormController({required this.getCompanyFormUseCase});

  var formList = RxList<FormModel>();
  var isSelectAll = false.obs;

  @override
  void onInit() {
    super.onInit();
    formList.value = List.generate(
      10,
      (i) => FormModel(
        id: "$i",
        industry: "Air Conditioning & Refrigerator",
        formName: "CD/10 Oil firing installation & commissioning reposition",
        formRefNo: "CD10",
        type: "Asset/Visit",
        isCheck: false,
        requiredAsset: false,
        showOn: ['Accept', 'Travel'],
      ),
    );
  }

  void requestGetForms({required int page, required int pageSize}) async {
    formList.value = List.generate(
      pageSize,
      (i) => FormModel(
          id: "$i",
          industry: "Air Conditioning & Refrigerator",
          formName: "CD/10 Oil firing installation & commissioning reposition",
          formRefNo: "CD10",
          type: "Asset/Visit",
          showOn: ['Accept', 'Travel'],
          isCheck: false),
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

class FormModel {
  final String id;
  final String industry;
  final String formName;
  final String formRefNo;
  final String type;
  bool? requiredAsset;
  bool? requiredVisit;
  List<String> showOn;
  bool isCheck;

  FormModel({
    required this.id,
    required this.industry,
    required this.formName,
    required this.formRefNo,
    required this.type,
    required this.isCheck,
    this.requiredAsset,
    this.requiredVisit,
    required this.showOn,
  });
}
