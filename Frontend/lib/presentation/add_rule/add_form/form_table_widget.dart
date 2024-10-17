import 'package:flutter/material.dart';

import '../../../app/config/app_colors.dart';
import '../../widgets/app_text.dart';
import 'add_form_controller.dart';
import 'add_form_pop_up.dart';

class FormTableWidget extends StatefulWidget {
  const FormTableWidget({
    super.key,
    required this.isSelectAll,
    required this.formList,
    required this.onSelectedChanged,
    required this.toggleSelectAll,
  });

  final bool isSelectAll;
  final List<FormModel> formList;
  final OnSelectedChanged onSelectedChanged;
  final ToggleSelectAll toggleSelectAll;

  @override
  State<FormTableWidget> createState() => _FormTableWidgetState();
}

class _FormTableWidgetState extends State<FormTableWidget> {
  final ScrollController _scrollHorizontal = ScrollController();
  final ScrollController _scrollVertical = ScrollController();

  /// form data
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.grey90,
          width: 1.0,
        ),
        borderRadius: BorderRadius.circular(3.0),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 12),
      child: Scrollbar(
        controller: _scrollVertical,
        thumbVisibility: true,
        scrollbarOrientation: ScrollbarOrientation.right,
        child: SingleChildScrollView(
          controller: _scrollVertical,
          scrollDirection: Axis.vertical,
          child: Scrollbar(
            controller: _scrollHorizontal,
            thumbVisibility: true,
            scrollbarOrientation: ScrollbarOrientation.bottom,
            child: SingleChildScrollView(
              controller: _scrollHorizontal,
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingRowHeight: 40.0,
                headingRowColor:
                    WidgetStateColor.resolveWith((states) => AppColors.greyFEF),
                horizontalMargin: 0,
                dataRowMinHeight: 48.0,
                dataRowMaxHeight: 48.0,
                columnSpacing: 8,
                columns: [
                  DataColumn(
                    label: SizedBox(
                      width: 40,
                      child: SizedBox(
                        height: 20,
                        width: 20,
                        child: Checkbox(
                          checkColor: AppColors.white,
                          hoverColor: AppColors.greyCCC,
                          activeColor: AppColors.green9A5,
                          side: WidgetStateBorderSide.resolveWith(
                            (states) => const BorderSide(
                              width: 1.0,
                              color: AppColors.greyCCC,
                            ),
                          ),
                          value: widget.isSelectAll,
                          onChanged: widget.toggleSelectAll,
                        ),
                      ),
                    ),
                  ),
                  _dataColumn(
                    value: 'Industry',
                    width: 249,
                    fontWeight: FontWeightType.semiBold,
                  ),
                  _dataColumn(
                    value: 'Form Name',
                    width: 249,
                    fontWeight: FontWeightType.semiBold,
                  ),
                  _dataColumn(
                    value: 'Form Ref.No',
                    width: 120,
                    fontWeight: FontWeightType.semiBold,
                  ),
                  _dataColumn(
                    value: 'Type',
                    width: 120,
                    fontWeight: FontWeightType.semiBold,
                  ),
                  DataColumn(
                    label: SizedBox(
                      width: 74,
                      child: AppText.primary(
                        'Preview',
                        fontWeight: FontWeightType.semiBold,
                        color: AppColors.black54,
                      ),
                    ),
                  ),
                ],
                rows: widget.formList
                    .map((e) => DataRow(
                          cells: [
                            DataCell(
                              SizedBox(
                                width: 40,
                                child: SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: Checkbox(
                                      checkColor: AppColors.white,
                                      hoverColor: AppColors.greyCCC,
                                      activeColor: AppColors.green9A5,
                                      side: WidgetStateBorderSide.resolveWith(
                                        (states) => const BorderSide(
                                          width: 1.0,
                                          color: AppColors.greyCCC,
                                        ),
                                      ),
                                      value: e.isCheck,
                                      onChanged: (v) {
                                        widget.onSelectedChanged(
                                            v!, widget.formList.indexOf(e));
                                      }),
                                ),
                              ),
                            ),
                            _dataCell(
                                value: e.industry,
                                width: 249,
                                overflow: TextOverflow.ellipsis),
                            _dataCell(
                                value: e.formName,
                                width: 249,
                                overflow: TextOverflow.ellipsis),
                            _dataCell(value: e.formRefNo, width: 120),
                            _dataCell(value: e.type, width: 120),
                            const DataCell(
                              SizedBox(
                                width: 74,
                                child: Icon(
                                  Icons.remove_red_eye,
                                  size: 18,
                                  color: AppColors.black54,
                                ),
                              ),
                            ),
                          ],
                        ))
                    .toList(),
              ),
            ),
          ),
        ),
      ),
    );
  }

  DataCell _dataCell({
    required String value,
    required double width,
    FontWeightType fontWeight = FontWeightType.regular,
    int maxLine = 1,
    TextOverflow? overflow,
  }) {
    return DataCell(
      _content(
        value: value,
        width: width,
        fontWeight: fontWeight,
        maxLine: maxLine,
        overflow: overflow,
      ),
    );
  }

  DataColumn _dataColumn({
    required String value,
    required double width,
    FontWeightType fontWeight = FontWeightType.regular,
    int maxLine = 1,
    TextOverflow? overflow,
  }) {
    return DataColumn(
      label: _content(
        value: value,
        width: width,
        fontWeight: fontWeight,
        maxLine: maxLine,
        overflow: overflow,
      ),
    );
  }

  Widget _content({
    required String value,
    required double width,
    FontWeightType fontWeight = FontWeightType.regular,
    int maxLine = 1,
    TextOverflow? overflow,
  }) {
    return SizedBox(
      width: width,
      child: AppText.primary(
        value,
        fontSize: 13,
        overflow: overflow,
        fontWeight: fontWeight,
        maxLines: maxLine,
        color: AppColors.black54,
      ),
    );
  }
}
