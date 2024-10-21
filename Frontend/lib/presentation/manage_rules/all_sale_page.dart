import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:smart_form_deployment/app/utils/app_extensions.dart';

import '../../../app/services/app_get_view_stateful.dart';
import '../../app/config/app_colors.dart';
import '../../app/config/app_constant.dart';
import '../../app/utils/sizes.dart';
import '../../domain/entity/all_invoice_entity.dart';
import '../../domain/entity/customer_tags_entity.dart';
import '../../generated/locales.g.dart';
import '../custom_widget/setting_view.dart';
import '../widgets/app_text.dart';
import '../widgets/button/left_icon_button.dart';
import '../widgets/common/empty_data_widget.dart';
import '../widgets/textfield/search_textfield.dart';
import 'all_sale_controller.dart';

class AllSalePage extends GetStatefulWidget<AllSaleController> {
  const AllSalePage({this.onNavigate, this.onDirectSale, super.key});

  // onNavigate is a function reference
  final void Function(String, String)? onNavigate; // Updated callback
  final void Function()? onDirectSale;

  @override
  State<AllSalePage> createState() => _AllSalePageState();
}

class _AllSalePageState extends State<AllSalePage> {
  AllSaleController get controller => widget.controller;

  /// All invoices data
  List<AllInvoiceEntity> get _allInvoiceData => controller.allInvoiceEntities;

  /// Controller
  TextEditingController get _searchController => controller.searchController;

  ScrollController get _scrollController => controller.scrollController;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader,
                gapH12,
                _buildSearchSection,
                gapH12,
                Row(
                  children: [
                    _customerTagsWidget(),
                    gapW24,
                    _customerSiteWidget(),
                  ],
                ),
                gapH12,
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          _jobTypeWidget(),
                          gapW12,
                          _jobTradeWidget(),
                        ],
                      ),
                    ),
                   gapW24,
                   _jobAssetsWidget()
                  ],
                ),
                gapH12,
                Row(
                  children: [
                    const Spacer(),
                    LeftIconButton(
                      height: 32,
                      icon: Icons.refresh_sharp,
                      padding: const EdgeInsets.only(left: 14.0, right: 12.0),
                      title: 'Reset Filter'.tr,
                      fontSize: 14,
                      fontWeightType: FontWeightType.regular,
                      color: AppColors.grey80,
                      borderColor: AppColors.grey80,
                      textColor: AppColors.black333,
                      iconColor: AppColors.black333,
                      onPressed: () {
                        if (widget.onDirectSale != null) {
                          widget.onDirectSale!();
                        }
                      },
                    ),
                    gapW12,
                    LeftIconButton(
                      height: 32,
                      icon: Icons.search,
                      padding: const EdgeInsets.only(left: 14.0, right: 12.0),
                      title: 'Search'.tr,
                      fontSize: 14,
                      fontWeightType: FontWeightType.regular,
                      color: AppColors.green948,
                      borderColor: AppColors.green948,
                      textColor: AppColors.grey96,
                      iconColor: AppColors.grey96,
                      onPressed: () {
                        if (widget.onDirectSale != null) {
                          widget.onDirectSale!();
                        }
                      },
                    ),
                  ],
                ),
                gapH12,
                if (_allInvoiceData.isEmpty &&
                    _searchController.text.isEmpty) ...[
                  _emptyView
                ] else ...[
                  _buildListView,
                  _buildPaginationControls,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Empty View
  Widget get _emptyView {
    return Center(
      child: EmptyDataWidget(
        emptyButtonText: LocaleKeys.addDirectSales_add_Direct_Sales,
        callback: () {
          if (widget.onDirectSale != null) {
            widget.onDirectSale!();
          }
        },
      ),
    );
  }

  Widget get _buildHeader {
    return Row(
      children: [
        AppText.h3(
          'Manage Rules'.tr,
          fontWeight: FontWeightType.bold,
        ),
        const Spacer(),
        LeftIconButton(
          height: 32,
          icon: Icons.add,
          padding: const EdgeInsets.only(left: 14.0, right: 12.0),
          title: 'Add Rule'.tr,
          fontSize: 14,
          fontWeightType: FontWeightType.regular,
          color: AppColors.cyanShade30,
          textColor: AppColors.grey96,
          iconColor: AppColors.grey96,
          onPressed: () {
            if (widget.onDirectSale != null) {
              widget.onDirectSale!();
            }
          },
        ),
      ],
    );
  }

  Widget get _buildSearchSection {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.regular(
          'Search'.tr,
          fontSize: 13,
          color: AppColors.grey30,
          fontWeight: FontWeightType.semiBold,
        ),
        gapH4,
        SearchTextField(
          controller: _searchController,
          onFieldSubmitted: (value) {
            controller.onSubmitSearch(searchTerm: value);
          },
          height: 32,
          hintText: LocaleKeys.searchHint_search_hint.tr,
          prefixIcon: const Icon(Icons.search, color: AppColors.grey777),
          suffixIcon: _searchController.text.isNotEmpty
              ? InkWell(
                  onTap: () {
                    controller.onSubmitSearch(searchTerm: '');
                  },
                  child: const Icon(
                    Icons.clear,
                    color: AppColors.grey777,
                  ),
                )
              : null,
          textAlign: TextAlign.start,
          backgroundColor: AppColors.white,
        ),
      ],
    );
  }

  Widget get _buildFilterSection {
    return Row(
      children: [
        AppText.small(
          LocaleKeys.filterBy_filter_by.tr,
          fontSize: 13,
          color: AppColors.grey30,
        ),
        gapW12,
      ],
    );
  }

  Widget _customerTagsWidget() {
    return Expanded(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(top: 5, bottom: 5),
            child: Row(
              children: <Widget>[
                Text(
                  LocaleKeys.txtTags_txt_tags.tr,
                  style: const TextStyle(
                    color: Color(0xff333333),
                    fontWeight: FontWeight.w600,
                    fontSize: 14.0,
                  ),
                ),
              ],
            ),
          ),
          Container(
            key: controller.tagsTypeKey,
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xffE0E0E0)),
              borderRadius: const BorderRadius.all(Radius.circular(4)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Wrap(
                    key: controller.wrapKey,
                    spacing: 1.0,
                    runSpacing: 1.0,
                    children: [
                      for (var tag in controller.customerTagsEntity.where((tag) => tag.isSelected))
                        Container(
                          margin: const EdgeInsets.only(
                              left: 3.0, top: 2.0, bottom: 1.0),
                          child: Chip(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                  4.0), // Adjust the radius as needed
                            ),
                            deleteIcon: const Icon(
                              Icons.close,
                              color: Color(0xff333333),
                              size: 14.0,
                            ),
                            onDeleted: () =>
                                controller.onCheckboxItemChanged(tag),
                            label: Text(
                              tag.title ?? '',
                              style: const TextStyle(
                                color: Color(0xff333333),
                              ),
                            ),
                          ),
                        ),
                      TextFormField(
                        controller: controller.tagsTypeTextEditingController,
                        textAlign: TextAlign.start,
                        onFieldSubmitted: (value) {
                          if (controller.tagsTypeTextEditingController.text.isNotEmpty) {
                            print(value);
                          }
                        },
                        onChanged: (value) {
                          print(value);
                        },
                        autofocus: false,
                        onTap: () async {
                          showTagsTypeDialog();
                        },
                        style: const TextStyle(color: AppColors.black333, fontSize: 12.0),
                        decoration: InputDecoration(
                          filled: false,
                          isDense: true,
                          hintText: controller.customerTagsEntity.any((tag) => tag.isSelected)
                              ? null
                              : LocaleKeys.common_select_an_option.tr,
                          contentPadding: const EdgeInsets.only(
                              left: 10, top: 13.0, bottom: 13.0),
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          hintStyle: const TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 40.0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 1.0,
                        height: controller.customerTagsEntity.any((tag) => tag.isSelected) ? controller.checkWrapHeight(true) : 32.0,
                        color: AppColors.greyFEF,
                      ),
                      Container(
                        alignment: Alignment.center,
                        child: const Padding(
                          padding: EdgeInsets.only(top: 4.0),
                          child: Icon(Icons.arrow_drop_down_outlined),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _jobTypeWidget() {
    return Expanded(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(top: 5, bottom: 5),
            child: Row(
              children: <Widget>[
                Text(
                  LocaleKeys.txtTags_txt_tags.tr,
                  style: const TextStyle(
                    color: Color(0xff333333),
                    fontWeight: FontWeight.w600,
                    fontSize: 14.0,
                  ),
                ),
              ],
            ),
          ),
          Container(
            key: controller.jobTypeKey,
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xffE0E0E0)),
              borderRadius: const BorderRadius.all(Radius.circular(4)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Wrap(
                    key: controller.jobWrapKey,
                    spacing: 1.0,
                    runSpacing: 1.0,
                    children: [
                      for (var tag in controller.customerTagsEntity.where((tag) => tag.isSelected))
                        Container(
                          margin: const EdgeInsets.only(
                              left: 3.0, top: 2.0, bottom: 1.0),
                          child: Chip(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                  4.0), // Adjust the radius as needed
                            ),
                            deleteIcon: const Icon(
                              Icons.close,
                              color: Color(0xff333333),
                              size: 14.0,
                            ),
                            onDeleted: () =>
                                controller.onCheckboxItemChanged(tag),
                            label: Text(
                              tag.title ?? '',
                              style: const TextStyle(
                                color: Color(0xff333333),
                              ),
                            ),
                          ),
                        ),
                      TextFormField(
                        controller: controller.tagsTypeTextEditingController,
                        textAlign: TextAlign.start,
                        onFieldSubmitted: (value) {
                          if (controller.tagsTypeTextEditingController.text
                              .isNotEmpty) {}
                        },
                        autofocus: false,
                        onTap: () async {
                          showJobTypeDialog();
                        },
                        style: const TextStyle(color: AppColors.black333, fontSize: 12.0),
                        decoration: InputDecoration(
                          filled: false,
                          isDense: true,
                          hintText: controller.customerTagsEntity.any((tag) => tag.isSelected)
                              ? null
                              : LocaleKeys.common_select_an_option.tr,
                          contentPadding: const EdgeInsets.only(
                              left: 10, top: 13.0, bottom: 13.0),
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          hintStyle: const TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 40.0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 1.0,
                        height: controller.customerTagsEntity.any((tag) => tag.isSelected) ? controller.checkWrapHeight(true) : 32.0,
                        color: AppColors.greyFEF,
                      ),
                      Container(
                        alignment: Alignment.center,
                        child: const Padding(
                          padding: EdgeInsets.only(top: 4.0),
                          child: Icon(Icons.arrow_drop_down_outlined),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _jobAssetsWidget() {
    return Expanded(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(top: 5, bottom: 5),
            child: Row(
              children: <Widget>[
                Text(
                  LocaleKeys.txtTags_txt_tags.tr,
                  style: const TextStyle(
                    color: Color(0xff333333),
                    fontWeight: FontWeight.w600,
                    fontSize: 14.0,
                  ),
                ),
              ],
            ),
          ),
          Container(
            key: controller.jobAssetsKey,
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xffE0E0E0)),
              borderRadius: const BorderRadius.all(Radius.circular(4)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Wrap(
                    key: controller.jobAssetsWrapKey,
                    spacing: 1.0,
                    runSpacing: 1.0,
                    children: [
                      for (var tag in controller.customerTagsEntity.where((tag) => tag.isSelected))
                        Container(
                          margin: const EdgeInsets.only(
                              left: 3.0, top: 2.0, bottom: 1.0),
                          child: Chip(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                  4.0), // Adjust the radius as needed
                            ),
                            deleteIcon: const Icon(
                              Icons.close,
                              color: Color(0xff333333),
                              size: 14.0,
                            ),
                            onDeleted: () =>
                                controller.onCheckboxItemChanged(tag),
                            label: Text(
                              tag.title ?? '',
                              style: const TextStyle(
                                color: Color(0xff333333),
                              ),
                            ),
                          ),
                        ),
                      TextFormField(
                        controller: controller.tagsTypeTextEditingController,
                        textAlign: TextAlign.start,
                        onFieldSubmitted: (value) {
                          if (controller.tagsTypeTextEditingController.text
                              .isNotEmpty) {}
                        },
                        autofocus: false,
                        onTap: () async {
                          showJobAssetsDialog();
                        },
                        style: const TextStyle(color: AppColors.black333, fontSize: 12.0),
                        decoration: InputDecoration(
                          filled: false,
                          isDense: true,
                          hintText: controller.customerTagsEntity.any((tag) => tag.isSelected)
                              ? null
                              : LocaleKeys.common_select_an_option.tr,
                          contentPadding: const EdgeInsets.only(
                              left: 10, top: 13.0, bottom: 13.0),
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          hintStyle: const TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 40.0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 1.0,
                        height: controller.customerTagsEntity.any((tag) => tag.isSelected) ? controller.checkWrapHeight(true) : 32.0,
                        color: AppColors.greyFEF,
                      ),
                      Container(
                        alignment: Alignment.center,
                        child: const Padding(
                          padding: EdgeInsets.only(top: 4.0),
                          child: Icon(Icons.arrow_drop_down_outlined),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _jobTradeWidget() {
    return Expanded(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(top: 5, bottom: 5),
            child: Row(
              children: <Widget>[
                Text(
                  LocaleKeys.txtTags_txt_tags.tr,
                  style: const TextStyle(
                    color: Color(0xff333333),
                    fontWeight: FontWeight.w600,
                    fontSize: 14.0,
                  ),
                ),
              ],
            ),
          ),
          Container(
            key: controller.jobTradeKey,
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xffE0E0E0)),
              borderRadius: const BorderRadius.all(Radius.circular(4)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Wrap(
                    key: controller.tradeWrapKey,
                    spacing: 1.0,
                    runSpacing: 1.0,
                    children: [
                      for (var tag in controller.customerTagsEntity.where((tag) => tag.isSelected))
                        Container(
                          margin: const EdgeInsets.only(
                              left: 3.0, top: 2.0, bottom: 1.0),
                          child: Chip(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                  4.0), // Adjust the radius as needed
                            ),
                            deleteIcon: const Icon(
                              Icons.close,
                              color: Color(0xff333333),
                              size: 14.0,
                            ),
                            onDeleted: () =>
                                controller.onCheckboxItemChanged(tag),
                            label: Text(
                              tag.title ?? '',
                              style: const TextStyle(
                                color: Color(0xff333333),
                              ),
                            ),
                          ),
                        ),
                      TextFormField(
                        controller: controller.tagsTypeTextEditingController,
                        textAlign: TextAlign.start,
                        onFieldSubmitted: (value) {
                          if (controller.tagsTypeTextEditingController.text
                              .isNotEmpty) {}
                        },
                        autofocus: false,
                        onTap: () async {
                          showJobTradeDialog();
                        },
                        style: const TextStyle(color: AppColors.black333, fontSize: 12.0),
                        decoration: InputDecoration(
                          filled: false,
                          isDense: true,
                          hintText: controller.customerTagsEntity.any((tag) => tag.isSelected)
                              ? null
                              : LocaleKeys.common_select_an_option.tr,
                          contentPadding: const EdgeInsets.only(
                              left: 10, top: 13.0, bottom: 13.0),
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          hintStyle: const TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 40.0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 1.0,
                        height: controller.customerTagsEntity.any((tag) => tag.isSelected) ? controller.checkWrapHeight(true) : 32.0,
                        color: AppColors.greyFEF,
                      ),
                      Container(
                        alignment: Alignment.center,
                        child: const Padding(
                          padding: EdgeInsets.only(top: 4.0),
                          child: Icon(Icons.arrow_drop_down_outlined),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _customerSiteWidget() {
    return Expanded(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(top: 5, bottom: 5),
            child: Row(
              children: <Widget>[
                Text(
                  LocaleKeys.txtTags_txt_tags.tr,
                  style: const TextStyle(
                    color: Color(0xff333333),
                    fontWeight: FontWeight.w600,
                    fontSize: 14.0,
                  ),
                ),
              ],
            ),
          ),
          Container(
            key: controller.siteTypeKey,
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xffE0E0E0)),
              borderRadius: const BorderRadius.all(Radius.circular(4)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Wrap(
                    key: controller.siteWrapKey,
                    spacing: 1.0,
                    runSpacing: 1.0,
                    children: [
                      for (var tag in controller.customerTagsEntity.where((tag) => tag.isSelected))
                        Container(
                          margin: const EdgeInsets.only(
                              left: 3.0, top: 2.0, bottom: 1.0),
                          child: Chip(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                  4.0), // Adjust the radius as needed
                            ),
                            deleteIcon: const Icon(
                              Icons.close,
                              color: Color(0xff333333),
                              size: 14.0,
                            ),
                            onDeleted: () =>
                                controller.onCheckboxItemChanged(tag),
                            label: Text(
                              tag.title ?? '',
                              style: const TextStyle(
                                color: Color(0xff333333),
                              ),
                            ),
                          ),
                        ),
                      TextFormField(
                        controller: controller.tagsTypeTextEditingController,
                        textAlign: TextAlign.start,
                        onFieldSubmitted: (value) {
                          if (controller.tagsTypeTextEditingController.text
                              .isNotEmpty) {}
                        },
                        autofocus: false,
                        onTap: () async {
                          showSiteTypeDialog();
                        },
                        style: const TextStyle(color: AppColors.black333, fontSize: 12.0),
                        decoration: InputDecoration(
                          filled: false,
                          isDense: true,
                          hintText: controller.customerTagsEntity.any((tag) => tag.isSelected)
                              ? null
                              : LocaleKeys.common_select_an_option.tr,
                          contentPadding: const EdgeInsets.only(
                              left: 10, top: 13.0, bottom: 13.0),
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          hintStyle: const TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 40.0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 1.0,
                        height: controller.customerTagsEntity.any((tag) => tag.isSelected) ? controller.checkWrapHeight(true) : 32.0,
                        color: AppColors.greyFEF,
                      ),
                      Container(
                        alignment: Alignment.center,
                        child: const Padding(
                          padding: EdgeInsets.only(top: 4.0),
                          child: Icon(Icons.arrow_drop_down_outlined),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget get _buildListView {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            AppText.h3(
              '${controller.totalInvoices} ${LocaleKeys.invoices_invoices.tr}',
              fontSize: 16,
              fontWeight: FontWeightType.bold,
            ),
            const Spacer(),
            SettingView(() {
              controller.columnsVisibility.refresh();
            }),
          ],
        ),
        gapH12,
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: AppColors.grey90,
              width: 1.0,
            ),
            borderRadius: BorderRadius.circular(3.0),
          ),
          child: Row(
            children: [
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return Scrollbar(
                      controller: _scrollController,
                      thumbVisibility: true,
                      scrollbarOrientation: ScrollbarOrientation.bottom,
                      child: SingleChildScrollView(
                        controller: _scrollController,
                        scrollDirection: Axis.horizontal,
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minWidth: constraints.maxWidth,
                          ),
                          child: Obx(() {
                            // Wrap DataTable in Obx to make it reactive
                            return DataTable(
                              headingRowHeight: 40.0,
                              headingRowColor: WidgetStateColor.resolveWith(
                                  (states) => AppColors.greyFEF),
                              dataRowMinHeight: 48.0,
                              dataRowMaxHeight: 48.0,
                              columns: _buildDataColumns,
                              // Reactive columns visibility
                              rows: _getCurrentPageRows,
                            );
                          }),
                        ),
                      ),
                    );
                  },
                ),
              ),
              Container(
                height: _getCurrentPageRows.length * 48.0,
                margin: const EdgeInsets.only(top: 40.0),
                decoration: const BoxDecoration(
                  color: AppColors.white,
                  border: Border(
                    left: BorderSide(
                      color: AppColors.grey90,
                      // Change this to your desired color
                      width: 1.0, // Adjust the width as needed
                    ),
                  ),
                ),
                width: 50.0,
                child: Column(
                  children: [
                    ...controller.dummyInvoices.map((item) {
                      return const SizedBox(
                        height: 48.0,
                        child: Icon(Icons.delete),
                      );
                    }),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Function to build the list of DataColumns based on visibility
  List<DataColumn> get _buildDataColumns {
    List<DataColumn> columns = [];
    for (var column in controller.columnsVisibility) {
      if (column.isChecked.value) {
        columns.add(_invoiceDataColumn(column.name));
      }
    }
    columns.add(_invoiceDataColumn(''));
    return columns;
  }

  /// Invoice rows
  List<DataRow> get _getCurrentPageRows {
    return _allInvoiceData.map((item) {
      return DataRow(cells: _buildDataCells(item, context));
    }).toList();
  }

  /// Function to build the list of DataCells based on visibility
  List<DataCell> _buildDataCells(
      AllInvoiceEntity item, BuildContext parentContext) {
    List<DataCell> cells = [];
    final enableColumns = controller.columnsVisibility
        .where((name) => name.isChecked.value == true);
    for (var column in enableColumns) {
      String invoiceData;

      if (column.key == ConstantsAllSaleColumnKey.forms) {
        invoiceData = item.getTotalIncludingVAT().toCurrency(symbol: '£');
      } else {
        invoiceData = item.toJson()[column.key].toString();
      }

      cells.add(
        _invoiceDataCell(
          invoiceData,
          item.invoiceId,
          column.key,
        ),
      );
    }
    cells.add(_buildActionsMenu(item, parentContext));
    return cells;
  }

  /// invoice data column
  DataColumn _invoiceDataColumn(String labelText) {
    return DataColumn(
      label: AppText.primary(
        labelText.tr,
        fontSize: 13.0,
        fontWeight: FontWeightType.semiBold,
        color: AppColors.todoTitle,
      ),
    );
  }

  /// Invoice data cell
  DataCell _invoiceDataCell(
    String invoiceNumber,
    String? invoiceId,
    String columnKey,
  ) {
    int maxVisibleItems = 1;
    int hiddenItemCount = controller.sampleItems.length - maxVisibleItems;
    final GlobalKey deleteButtonKey = GlobalKey();
    if (columnKey == ConstantsAllSaleColumnKey.forms) {
      return DataCell(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            ...controller.sampleItems.take(maxVisibleItems).map((item) {
              return AppText.primary(
                item,
                fontSize: 13.0,
                fontWeight: FontWeightType.regular,
                color: AppColors.black54,
              );
            }),

            // If there are more than 5 items, show a "+X items" message
            if (controller.sampleItems.length > maxVisibleItems)
              GestureDetector(
                key: deleteButtonKey,
                onTap: () {
                  showDeleteOverlay(
                    context,
                    deleteButtonKey,
                    () {},
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4.0),
                    color: AppColors.greyFEF,
                  ),
                  alignment: Alignment.center,
                  margin: const EdgeInsets.only(left: 4.0),
                  height: 20.0,
                  width: 23.0,
                  child: AppText.primary(
                    '+$hiddenItemCount',
                    fontSize: 13.0,
                    fontWeight: FontWeightType.regular,
                    color: AppColors.green8DB,
                  ),
                ),
              ),
          ],
        ),
      );
    } else {
      return DataCell(
        GestureDetector(
          onTap: () {
            if (widget.onNavigate != null && invoiceId != null) {
              widget.onNavigate!(invoiceNumber, invoiceId);
            }
          },
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 470.0),
            child: AppText.primary(
              columnKey = invoiceNumber.tr,
              color: columnKey != ConstantsAllSaleColumnKey.ruleName
                  ? AppColors.grey30
                  : AppColors.green8DB,
              fontSize: 13.0,
              fontWeight: FontWeightType.regular,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
        ),
      );
    }
  }

  /// Action Menu
  DataCell _buildActionsMenu(
      AllInvoiceEntity invoice, BuildContext parentContext) {
    return DataCell(
      PopupMenuButton(
        splashRadius: 20,
        tooltip: '',
        icon: const Icon(Icons.more_vert),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        clipBehavior: Clip.hardEdge,
        position: PopupMenuPosition.under,
        menuPadding: const EdgeInsets.all(4.0),
        shadowColor: AppColors.grey70,
        onSelected: (item) => controller.onSelected(item),
        itemBuilder: (context) => [
          PopupMenuItem(
            onTap: () async {},
            enabled: true,
            value: 0,
            child: Row(
              children: [
                const Icon(Icons.print, size: 20),
                gapW8,
                AppText.primary(
                  LocaleKeys.print_print.tr,
                  color: AppColors.todoTitle,
                  fontSize: 13.0,
                  fontWeight: FontWeightType.regular,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ],
            ),
          ),
          PopupMenuItem(
            value: 1,
            onTap: () async {},
            child: Row(
              children: [
                const Icon(Icons.download, size: 20),
                gapW8,
                AppText.primary(
                  LocaleKeys.download_download.tr,
                  color: AppColors.todoTitle,
                  fontSize: 13.0,
                  fontWeight: FontWeightType.regular,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget get _buildPaginationControls {
    int totalPages =
        (controller.totalInvoices / controller.rowsPerPage.value).ceil();
    List<Widget> pageButtons = [];

    // Define how many pages to show at a time
    int maxVisibleButtons = 10;
    int currentPageRangeStart =
        ((controller.currentPage.value - 1) ~/ maxVisibleButtons) *
                maxVisibleButtons +
            1;
    int currentPageRangeEnd =
        (currentPageRangeStart + maxVisibleButtons - 1).clamp(1, totalPages);

    // Create page buttons dynamically based on current page range
    for (int i = currentPageRangeStart; i <= currentPageRangeEnd; i++) {
      pageButtons.add(
        GestureDetector(
          onTap: () {
            controller.currentPage.value = i;
            controller.findAllInvoices();
          },
          child: Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
            decoration: BoxDecoration(
              border: const Border(
                right: BorderSide(color: AppColors.grey90, width: 1.0),
              ),
              color: controller.currentPage.value == i
                  ? AppColors.cyanShade30
                  : Colors.transparent,
            ),
            child: Text(
              '$i',
              style: TextStyle(
                color: controller.currentPage.value == i
                    ? Colors.white
                    : AppColors.green8DB,
              ),
            ),
          ),
        ),
      );
    }

    // Add "Previous 10" button if the current page range is not the first one
    if (currentPageRangeStart > 1) {
      pageButtons.insert(
        0,
        GestureDetector(
          onTap: () {
            // Go to the previous set of 10 pages
            controller.currentPage.value = currentPageRangeStart - 1;
            controller.findAllInvoices();
          },
          child: Container(
            decoration: const BoxDecoration(
              border: Border(
                left: BorderSide(color: AppColors.grey90, width: 1.0),
                right: BorderSide(color: AppColors.grey90, width: 1.0),
              ),
            ),
            padding:
                const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
            child:
                const Text('...', style: TextStyle(color: AppColors.green8DB)),
          ),
        ),
      );
    }

    // Add "Next 10" button if there are more pages after the current range
    if (currentPageRangeEnd < totalPages) {
      pageButtons.add(
        GestureDetector(
          onTap: () {
            // Go to the next set of 10 pages
            controller.currentPage.value = currentPageRangeEnd + 1;
            controller.findAllInvoices();
          },
          child: Container(
            decoration: const BoxDecoration(
              border: Border(
                left: BorderSide(color: AppColors.grey90, width: 1.0),
                right: BorderSide(color: AppColors.grey90, width: 1.0),
              ),
            ),
            padding:
                const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
            child:
                const Text('...', style: TextStyle(color: AppColors.green8DB)),
          ),
        ),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          height: 32.0,
          margin: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(
              color: AppColors.grey90,
              width: 1.0,
            ),
            borderRadius: BorderRadius.circular(3.0),
          ),
          child: Row(
            children: [
              IconButton(
                padding: const EdgeInsets.only(left: 8),
                constraints: const BoxConstraints(),
                icon: Icon(
                  Icons.keyboard_double_arrow_left,
                  size: 16,
                  color: controller.currentPage.value > 1
                      ? AppColors.green8DB
                      : AppColors.grey70,
                ),
                splashRadius: 20,
                onPressed: controller.currentPage.value > 1
                    ? () {
                        controller.currentPage.value = 1;
                        controller.findAllInvoices();
                      }
                    : null,
              ),
              IconButton(
                padding: const EdgeInsets.only(left: 8, right: 5),
                constraints: const BoxConstraints(),
                icon: Icon(
                  Icons.chevron_left,
                  size: 16,
                  color: controller.currentPage.value > 1
                      ? AppColors.green8DB
                      : AppColors.grey70,
                ),
                splashRadius: 20,
                onPressed: controller.currentPage.value > 1
                    ? () {
                        controller.currentPage.value--;
                        controller.findAllInvoices();
                      }
                    : null,
              ),
              Row(children: pageButtons),
              IconButton(
                padding: const EdgeInsets.only(left: 5, right: 8),
                constraints: const BoxConstraints(),
                icon: Icon(
                  Icons.chevron_right,
                  size: 16,
                  color: controller.currentPage.value < totalPages
                      ? AppColors.green8DB
                      : AppColors.grey70,
                ),
                splashRadius: 20,
                onPressed: controller.currentPage.value < totalPages
                    ? () {
                        controller.currentPage.value++;
                        controller.findAllInvoices();
                      }
                    : null,
              ),
              IconButton(
                padding: const EdgeInsets.only(right: 8),
                constraints: const BoxConstraints(),
                icon: Icon(
                  Icons.keyboard_double_arrow_right,
                  size: 16,
                  color: controller.currentPage.value < totalPages
                      ? AppColors.green8DB
                      : AppColors.grey70,
                ),
                splashRadius: 20,
                onPressed: controller.currentPage.value < totalPages
                    ? () {
                        controller.currentPage.value = totalPages;
                        controller.findAllInvoices();
                      }
                    : null,
              ),
            ],
          ),
        ),
        Container(
          height: 32.0,
          margin: const EdgeInsets.only(top: 12, bottom: 12, right: 12),
          padding: const EdgeInsets.only(left: 12.0, right: 8.0),
          decoration: BoxDecoration(
            border: Border.all(
              color: AppColors.grey90,
              width: 1.0,
            ),
            borderRadius: BorderRadius.circular(3.0),
          ),
          child: DropdownButton<int>(
            focusColor: Colors.transparent,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.normal,
              fontFamily: FontFamilyType.openSan.name(),
            ),
            padding: EdgeInsets.zero,
            value: controller.rowsPerPage.value,
            underline: const SizedBox.shrink(),
            icon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8.0),
                  height: 32.0,
                  width: 1.0,
                  color: AppColors.grey90, // Color of the line
                ),
                const Icon(Icons.arrow_drop_down),
              ],
            ),
            onChanged: (int? newValue) {
              controller.rowsPerPage.value = newValue!;
              controller.currentPage.value = 1; // Reset to first page
              controller.findAllInvoices();
            },
            items: [5, 10, 20, 50].map<DropdownMenuItem<int>>((int value) {
              return DropdownMenuItem<int>(
                value: value,
                child: Padding(
                  padding: EdgeInsets.zero,
                  child: AppText.primary(
                    '$value ${LocaleKeys.resultsPerPage_results_per_page.tr}',
                    color: AppColors.todoTitle,
                    fontSize: 13.0,
                    fontWeight: FontWeightType.regular,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  void showDeleteOverlay(
      BuildContext context, GlobalKey buttonKey, VoidCallback onDeletePressed) {
    // Remove any existing overlay
    removeDeleteOverlay();

    final RenderBox renderBox =
        buttonKey.currentContext?.findRenderObject() as RenderBox;
    final Offset buttonPosition =
        renderBox.localToGlobal(Offset.zero); // Get button's global position

    controller.overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: 0,
        left: 0,
        right: 0,
        bottom: 0,
        child: GestureDetector(
          onTap: () {
            removeDeleteOverlay();
          },
          child: Stack(
            children: <Widget>[
              Container(color: Colors.transparent),
              Positioned(
                top: buttonPosition.dy - 67,
                left: buttonPosition.dx - 85,
                child: Material(
                  color: Colors.transparent,
                  child: Column(
                    children: [
                      Container(
                        constraints: const BoxConstraints(
                            maxWidth: 200.0, minWidth: 200.0, maxHeight: 56.0),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 7,
                              offset: Offset(4, 8), // Shadow position
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ...controller.sampleItems.skip(1).map((item) {
                                return Row(
                                  children: [
                                    gapW12,
                                    Container(
                                      height: 4.0,
                                      width: 4.0,
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(100.0),
                                          color: AppColors.black54),
                                    ),
                                    gapW8,
                                    AppText.primary(
                                      item,
                                      fontSize: 13.0,
                                      fontWeight: FontWeightType.regular,
                                      color: AppColors.black54,
                                    ),
                                    gapW12,
                                  ],
                                );
                              }),
                            ],
                          ),
                        ),
                      ),
                      CustomPaint(
                        size: const Size(18.0, 10.0),
                        // Define the size of the triangle
                        painter: TrianglePainter(
                            color: AppColors.white), // Paint the triangle
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    Overlay.of(context).insert(controller.overlayEntry!);
  }

  void removeDeleteOverlay() {
    if (controller.overlayEntry != null) {
      controller.overlayEntry!.remove();
      controller.overlayEntry = null;
    }
  }

  /// Tags type dialog.
  void showTagsTypeDialog() {
    RenderBox renderBox =
    controller.tagsTypeKey.currentContext!.findRenderObject() as RenderBox;
    Offset position = renderBox.localToGlobal(Offset.zero);
    Size size = renderBox.size;

    double screenWidth = Get.width;
    double dialogWidth = size.width + 80;

    double leftPosition = position.dx - (dialogWidth - size.width) / 2.0;

    // Prevent the dialog from going outside the screen width
    if (leftPosition + dialogWidth > screenWidth) {
      leftPosition =
          screenWidth - dialogWidth; // Adjust to fit within the screen bounds
    }
    Get.dialog(
      barrierColor: Colors.transparent,
      Stack(
        children: [
          Positioned(
            left: leftPosition,
            top: position.dy + size.height - 18.0,
            child: Material(
              color: Colors.transparent,
              child: GetBuilder(
                init: controller,
                id: 'customer_tags_dialog',
                builder: (controller) {
                  return SizedBox(
                    width: dialogWidth,
                    child: Dialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: SizedBox(
                        width: dialogWidth,
                        height: 120.0,
                        child: ListView(
                          children: [
                            ...controller.customerTagsEntity
                                .map<Widget>((country) => _buildItemWidget(
                              value: country,
                              onCheckboxItemChanged: (item) {
                                controller.onCheckboxItemChanged(item);
                              },
                            )),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
      barrierDismissible: true,
    );
  }

  /// Tags type dialog.
  void showJobTypeDialog() {
    RenderBox renderBox =
    controller.jobTypeKey.currentContext!.findRenderObject() as RenderBox;
    Offset position = renderBox.localToGlobal(Offset.zero);
    Size size = renderBox.size;

    double screenWidth = Get.width;
    double dialogWidth = size.width + 80;

    double leftPosition = position.dx - (dialogWidth - size.width) / 2.0;

    // Prevent the dialog from going outside the screen width
    if (leftPosition + dialogWidth > screenWidth) {
      leftPosition =
          screenWidth - dialogWidth; // Adjust to fit within the screen bounds
    }
    Get.dialog(
      barrierColor: Colors.transparent,
      Stack(
        children: [
          Positioned(
            left: leftPosition,
            top: position.dy + size.height - 18.0,
            child: Material(
              color: Colors.transparent,
              child: GetBuilder(
                init: controller,
                id: 'customer_tags_dialog',
                builder: (controller) {
                  return SizedBox(
                    width: dialogWidth,
                    child: Dialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: SizedBox(
                        width: dialogWidth,
                        height: 120.0,
                        child: ListView(
                          children: [
                            ...controller.customerTagsEntity
                                .map<Widget>((country) => _buildItemWidget(
                              value: country,
                              onCheckboxItemChanged: (item) {
                                controller.onCheckboxItemChanged(item);
                              },
                            )),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
      barrierDismissible: true,
    );
  }

  void showJobAssetsDialog() {
    RenderBox renderBox =
    controller.jobAssetsKey.currentContext!.findRenderObject() as RenderBox;
    Offset position = renderBox.localToGlobal(Offset.zero);
    Size size = renderBox.size;

    double screenWidth = Get.width;
    double dialogWidth = size.width + 80;

    double leftPosition = position.dx - (dialogWidth - size.width) / 2.0;

    // Prevent the dialog from going outside the screen width
    if (leftPosition + dialogWidth > screenWidth) {
      leftPosition =
          screenWidth - dialogWidth; // Adjust to fit within the screen bounds
    }
    Get.dialog(
      barrierColor: Colors.transparent,
      Stack(
        children: [
          Positioned(
            left: leftPosition + 17.0,
            top: position.dy + size.height - 18.0,
            child: Material(
              color: Colors.transparent,
              child: GetBuilder(
                init: controller,
                id: 'customer_tags_dialog',
                builder: (controller) {
                  return SizedBox(
                    width: dialogWidth,
                    child: Dialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: SizedBox(
                        width: dialogWidth,
                        height: 120.0,
                        child: ListView(
                          children: [
                            ...controller.customerTagsEntity
                                .map<Widget>((country) => _buildItemWidget(
                              value: country,
                              onCheckboxItemChanged: (item) {
                                controller.onCheckboxItemChanged(item);
                              },
                            )),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
      barrierDismissible: true,
    );
  }

  /// Tags type dialog.
  void showJobTradeDialog() {
    RenderBox renderBox =
    controller.jobTradeKey.currentContext!.findRenderObject() as RenderBox;
    Offset position = renderBox.localToGlobal(Offset.zero);
    Size size = renderBox.size;

    double screenWidth = Get.width;
    double dialogWidth = size.width + 80;

    double leftPosition = position.dx - (dialogWidth - size.width) / 2.0;

    // Prevent the dialog from going outside the screen width
    if (leftPosition + dialogWidth > screenWidth) {
      leftPosition =
          screenWidth - dialogWidth; // Adjust to fit within the screen bounds
    }
    Get.dialog(
      barrierColor: Colors.transparent,
      Stack(
        children: [
          Positioned(
            left: leftPosition,
            top: position.dy + size.height - 18.0,
            child: Material(
              color: Colors.transparent,
              child: GetBuilder(
                init: controller,
                id: 'customer_tags_dialog',
                builder: (controller) {
                  return SizedBox(
                    width: dialogWidth,
                    child: Dialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: SizedBox(
                        width: dialogWidth,
                        height: 120.0,
                        child: ListView(
                          children: [
                            ...controller.customerTagsEntity
                                .map<Widget>((country) => _buildItemWidget(
                              value: country,
                              onCheckboxItemChanged: (item) {
                                controller.onCheckboxItemChanged(item);
                              },
                            )),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
      barrierDismissible: true,
    );
  }

  /// Tags type dialog.
  void showSiteTypeDialog() {
    RenderBox renderBox =
    controller.siteTypeKey.currentContext!.findRenderObject() as RenderBox;
    Offset position = renderBox.localToGlobal(Offset.zero);
    Size size = renderBox.size;

    double screenWidth = Get.width;
    double dialogWidth = size.width+80;

    double leftPosition = position.dx - (dialogWidth - size.width) / 2.0;

    // Prevent the dialog from going outside the screen width
    if (leftPosition + dialogWidth > screenWidth) {
      leftPosition =
          screenWidth - dialogWidth; // Adjust to fit within the screen bounds
    }
    Get.dialog(
      barrierColor: Colors.transparent,
      Stack(
        children: [
          Positioned(
            left: leftPosition+17,
            top: position.dy + size.height - 18.0,
            child: Material(
              color: Colors.transparent,
              child: GetBuilder(
                init: controller,
                id: 'customer_tags_dialog',
                builder: (controller) {
                  return SizedBox(
                    width: dialogWidth,
                    child: Dialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: SizedBox(
                        width: dialogWidth,
                        height: 120.0,
                        child: ListView(
                          children: [
                            ...controller.customerTagsEntity
                                .map<Widget>((country) => _buildItemWidget(
                              value: country,
                              onCheckboxItemChanged: (item) {
                                controller.onCheckboxItemChanged(item);
                              },
                            )),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
      barrierDismissible: true,
    );
  }

  Widget _buildItemWidget({
    required CustomerTagsEntity value,
    required Function(CustomerTagsEntity) onCheckboxItemChanged,
  }) {
    return Material(
      color: AppColors.white,
      child: InkWell(
        onTap: () async {
          await HapticFeedback.lightImpact();
          onCheckboxItemChanged(value);
        },
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 15,
                horizontal: 20,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: Checkbox(
                      checkColor: AppColors.white,
                      activeColor: AppColors.green9A5,
                      side: WidgetStateBorderSide.resolveWith(
                            (states) => const BorderSide(
                          width: 1.0,
                          color: AppColors.greyCCC,
                        ),
                      ),
                      value: value.isSelected,
                      onChanged: (_) async {
                        await HapticFeedback.lightImpact();
                        onCheckboxItemChanged(value);
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text('${value.title}')),
                ],
              ),
            ),
            Container(
              height: 1,
              color: AppColors.black0E0,
            ),
          ],
        ),
      ),
    );
  }
}

class TrianglePainter extends CustomPainter {
  final Color color;

  TrianglePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    Path path = Path();
    path.moveTo(0, 0); // Top-left corner
    path.lineTo(size.width, 0); // Top-right corner
    path.lineTo(size.width / 2, size.height); // Bottom center point
    path.close(); // Complete the triangle

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
