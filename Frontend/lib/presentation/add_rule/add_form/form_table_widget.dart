import 'package:flutter/material.dart';

import '../../../app/config/app_colors.dart';
import '../../../domain/entity/company_form_entity.dart';
import '../../custom_widget/table_common_widget.dart';
import '../../widgets/app_text.dart';
import 'add_form_pop_up.dart';
import 'dart:html' as html;

class FormTableWidget extends StatefulWidget {
  const FormTableWidget({
    super.key,
    required this.isSelectAll,
    required this.formList,
    required this.onSelectedChanged,
    required this.toggleSelectAll,
  });

  final bool isSelectAll;
  final List<CompanyFormEntity> formList;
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
                      child: cellCheckBox(
                        value: widget.isSelectAll,
                        onChanged: widget.toggleSelectAll,
                      ),
                    ),
                  ),
                  dataColumn(
                    value: 'Industry',
                    width: 249,
                    fontWeight: FontWeightType.semiBold,
                  ),
                  dataColumn(
                    value: 'Form Name',
                    width: 249,
                    fontWeight: FontWeightType.semiBold,
                  ),
                  dataColumn(
                    value: 'Form Ref.No',
                    width: 120,
                    fontWeight: FontWeightType.semiBold,
                  ),
                  dataColumn(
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
                                child: cellCheckBox(
                                  value: e.isCheck,
                                  onChanged: (v) {
                                    widget.onSelectedChanged(
                                        v!, widget.formList.indexOf(e));
                                  },
                                ),
                              ),
                            ),
                            dataCell(
                                value: e.industry ?? '',
                                width: 249,
                                overflow: TextOverflow.ellipsis),
                            dataCell(
                                value: e.name ?? '',
                                width: 249,
                                overflow: TextOverflow.ellipsis),
                            dataCell(value: e.formId.toString(), width: 120),
                            dataCell(value: e.type ?? '', width: 120),
                            DataCell(
                              e.isValidUrl()
                                  ? InkWell(
                                      onTap: () {
                                        html.window
                                            .open(e.reviewUrl ?? '', 'Preview');
                                      },
                                      child: const SizedBox(
                                        width: 74,
                                        child: Icon(
                                          Icons.remove_red_eye,
                                          size: 18,
                                          color: AppColors.black54,
                                        ),
                                      ),
                                    )
                                  : Container(),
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
}
