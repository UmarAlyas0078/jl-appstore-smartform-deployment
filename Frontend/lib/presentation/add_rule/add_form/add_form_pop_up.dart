import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_form_deployment/domain/entity/industry_entity.dart';
import 'package:smart_form_deployment/presentation/add_rule/add_form/add_form_controller.dart';

import '../../../app/config/app_colors.dart';
import '../../../app/utils/sizes.dart';
import '../../../domain/entity/company_form_entity.dart';
import '../../widgets/app_text.dart';
import '../../widgets/button/primary_button.dart';
import '../../widgets/indicator/pagination_indicator_widget.dart';
import 'filter_section_widget.dart';
import 'form_table_widget.dart';

typedef OnAddForm = Function(List<CompanyFormEntity>);
typedef OnSelectedChanged = Function(bool, int);
typedef ToggleSelectAll = Function(bool?);

class AddFormPopUp extends StatefulWidget {
  const AddFormPopUp({
    super.key,
    required this.onAddForm,
  });

  final OnAddForm onAddForm;

  @override
  State<AddFormPopUp> createState() => _AddFormPopUpState();
}

class _AddFormPopUpState extends State<AddFormPopUp> {
  final _controller = Get.find<AddFormController>();

  List<CompanyFormEntity> get _formList => _controller.formList.toList();

  List<IndustryEntity> get _industryList => _controller.industryList.toList();

  List<CompanyFormEntity> get _selectedFormList =>
      _controller.formList.where((f) => f.isCheck).toList();

  bool get _isSelectAll => _controller.isSelectAll.value;

  bool get _isValidated => _selectedFormList.isNotEmpty;

  int get _pageSize => _controller.pageSize.value;

  int get _totalItems => _controller.totalItems.value;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Obx(() => SingleChildScrollView(
            child: SizedBox(
              height: 824,
              width: 930,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  /// Header

                  Container(
                    padding: const EdgeInsets.only(left: 16, right: 16, top: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppText.h4(
                          'Add Forms',
                          fontWeight: FontWeightType.bold,
                        ),
                        IconButton(
                          onPressed: () {
                            Get.back();
                          },
                          icon: const Icon(
                            Icons.close,
                            size: 24,
                            color: AppColors.grey77,
                          ),
                        ),
                      ],
                    ),
                  ),
                  gapH12,
                  const Divider(
                    height: 1,
                  ),
                  gapH20,
                  FilterSection(
                    onSearchFilter: (value) async {
                      await _controller.requestGetForms(
                        page: 1,
                        pSize: 10,
                        searchFilter: value,
                      );
                    },
                    industries: _industryList,
                    onSearchByIndustries: (values) async {
                      await _controller.requestGetForms(
                        page: 1,
                        pSize: 10,
                        searchFilter: '',
                        industries: values,
                      );
                    },
                    onSearchIndustry: (value) async {
                      await _controller.requestGetIndustries(
                          searchFilter: value);
                      setState(() {});
                    },
                  ),
                  gapH20,
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    alignment: Alignment.centerLeft,
                    child: AppText.primary(
                      '${_selectedFormList.length}/$_pageSize selected',
                      fontSize: 13,
                      color: AppColors.black54,
                    ),
                  ),
                  gapH12,
                  Expanded(
                    child: FormTableWidget(
                      formList: _formList,
                      isSelectAll: _isSelectAll,
                      onSelectedChanged: (selected, index) {
                        _controller.setSelectedForm(
                            selected: selected, index: index);
                      },
                      toggleSelectAll: (selectAll) {
                        _controller.toggleSelectAll(selectAll: selectAll);
                      },
                    ),
                  ),
                  PaginationIndicatorWidget(
                    totalItem: _totalItems,
                    onSelectPage: (page, pageSize) {
                      _controller.requestGetForms(
                          page: page, pSize: pageSize, searchFilter: '');
                    },
                  ),

                  /// Button
                  gapH12,
                  const Divider(
                    height: 1,
                  ),
                  gapH12,
                  Container(
                    padding: const EdgeInsets.only(right: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: <Widget>[
                        PrimaryButton(
                          title: 'Cancel',
                          onPressed: () {
                            Get.back();
                          },
                          width: 80,
                          height: 32,
                          fontSize: 14,
                          fontWeight: FontWeightType.regular,
                          color: AppColors.greyFEF,
                          textColor: AppColors.black333,
                        ),
                        const SizedBox(width: 12),
                        PrimaryButton(
                          title: 'Add',
                          onPressed: () {
                            widget.onAddForm(_selectedFormList);
                            Get.back();
                          },
                          color: _isValidated
                              ? AppColors.green9A5
                              : AppColors.greyFEF,
                          textColor: _isValidated
                              ? AppColors.white
                              : AppColors.disableColor,
                          fontSize: 14,
                          fontWeight: FontWeightType.regular,
                          width: 80,
                          height: 32,
                        ),
                      ],
                    ),
                  ),
                  gapH12,
                ],
              ),
            ),
          )),
    );
  }
}
