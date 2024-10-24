import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:smart_form_deployment/domain/entity/customer_entity.dart';
import 'package:smart_form_deployment/domain/entity/form_rules_entity.dart';

import '../../../app/services/app_get_view_stateful.dart';
import '../../app/config/app_colors.dart';
import '../../app/config/app_constant.dart';
import '../../app/utils/sizes.dart';
import '../../app/utils/util.dart';
import '../../generated/locales.g.dart';
import '../custom_widget/setting_view.dart';
import '../widgets/app_text.dart';
import '../widgets/button/left_icon_button.dart';
import '../widgets/button/primary_button.dart';
import '../widgets/textfield/search_textfield.dart';
import 'manage_rules_controller.dart';

class ManageRulesPage extends GetStatefulWidget<ManageRulesController> {
  const ManageRulesPage({this.onNavigate, this.onAddRule, super.key});

  // onNavigate is a function reference
  final void Function(String, String)? onNavigate;
  final void Function()? onAddRule;

  @override
  State<ManageRulesPage> createState() => _ManageRulesPageState();
}

class _ManageRulesPageState extends State<ManageRulesPage> {
  ManageRulesController get controller => widget.controller;

  List<FormRulesEntity> get _allFormRulesData => controller.formRulesEntities;

  TextEditingController get _searchController => controller.searchController;

  ScrollController get _scrollController => controller.scrollController;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                  _customerWidget(),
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
                        _tradeWidget(),
                      ],
                    ),
                  ),
                  gapW24,
                  _assetsClassWidget()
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
                    onPressed: () async {
                      controller.resetFilter();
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
                    onPressed: () async {
                      await controller.findAllFormRules();
                    },
                  ),
                ],
              ),
              gapH12,
              Obx(
                () => Column(
                  children: [
                    if (_allFormRulesData.isEmpty &&
                        _searchController.text.isEmpty) ...[
                      _buildListView,
                    ] else ...[
                      if (_allFormRulesData.isEmpty) ...{
                        _buildListView,
                      } else ...{
                        _buildListView,
                        _buildPaginationControls,
                      }
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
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
            if (widget.onAddRule != null) {
              widget.onAddRule!();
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

  Widget _customerWidget() {
    return Expanded(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(top: 5, bottom: 5),
            child: Row(
              children: <Widget>[
                Text(
                  'Customer'.tr,
                  style: const TextStyle(
                    color: Color(0xff333333),
                    fontWeight: FontWeight.w600,
                    fontSize: 14.0,
                  ),
                ),
              ],
            ),
          ),
          Obx(
            () => Container(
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
                        for (var tag in controller.selectedCustomers
                            .where((tag) => tag.isSelected))
                          Container(
                            margin: const EdgeInsets.only(
                                left: 3.0, top: 2.0, bottom: 1.0),
                            child: Chip(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4.0),
                              ),
                              backgroundColor: AppColors.green8DB,
                              onDeleted: () =>
                                  controller.onCustomerItemChanged(tag),
                              deleteIcon: const Icon(
                                Icons.close,
                                color: AppColors.grey5F5,
                                size: 14.0,
                              ),
                              label: AppText.primary(
                                tag.name,
                                fontWeight: FontWeightType.regular,
                                color: AppColors.grey5F5,
                              ),
                            ),
                          ),
                        TextFormField(
                          controller: controller.customerTextEditingController,
                          textAlign: TextAlign.start,
                          focusNode: controller.tagsFocusNode,
                          onFieldSubmitted: (value) {},
                          onChanged: (value) {
                            controller.onCustomerSearchChanged(value);
                          },
                          autofocus: false,
                          onTap: () async {
                            await showCustomerDialog();
                          },
                          cursorColor: AppColors.black333,
                          style: const TextStyle(
                              color: AppColors.black333, fontSize: 12.0),
                          decoration: InputDecoration(
                            filled: false,
                            isDense: true,
                            hintText: controller.customersEntityList
                                    .any((tag) => tag.isSelected)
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
                          height: controller.customersEntityList
                                  .any((tag) => tag.isSelected)
                              ? controller.checkWrapHeight(true)
                              : 32.0,
                          color: AppColors.greyFEF,
                        ),
                        if (controller.customersIsLoading.value) ...{
                          _loadingIndicator(),
                        } else ...{
                          Container(
                            alignment: Alignment.center,
                            child: const Padding(
                              padding: EdgeInsets.only(top: 4.0),
                              child: Icon(Icons.arrow_drop_down_outlined),
                            ),
                          ),
                        },
                      ],
                    ),
                  ),
                ],
              ),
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
                  'Site'.tr,
                  style: const TextStyle(
                    color: Color(0xff333333),
                    fontWeight: FontWeight.w600,
                    fontSize: 14.0,
                  ),
                ),
              ],
            ),
          ),
          Obx(
            () => Container(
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
                        for (var tag in controller.selectedSites
                            .where((tag) => tag.isSelected))
                          Container(
                            margin: const EdgeInsets.only(
                                left: 3.0, top: 2.0, bottom: 1.0),
                            child: Chip(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  4.0,
                                ), // Adjust the radius as needed
                              ),
                              onDeleted: () {
                                controller.onSiteItemChanged(tag);
                              },
                              backgroundColor: AppColors.green8DB,
                              deleteIcon: const Icon(
                                Icons.close,
                                color: AppColors.grey5F5,
                                size: 14.0,
                              ),
                              label: AppText.primary(
                                tag.name,
                                fontWeight: FontWeightType.regular,
                                color: AppColors.grey5F5,
                              ),
                            ),
                          ),
                        TextFormField(
                          controller: controller.siteTextEditingController,
                          textAlign: TextAlign.start,
                          autofocus: false,
                          onTap: () async {
                            showSiteDialog();
                          },
                          onChanged: (value) async {
                            controller.onSitesSearchChanged(value);
                          },
                          style: const TextStyle(
                              color: AppColors.black333, fontSize: 12.0),
                          decoration: InputDecoration(
                            filled: false,
                            isDense: true,
                            hintText: controller.siteEntityList
                                    .any((tag) => tag.isSelected)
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
                          height: controller.siteEntityList
                                  .any((tag) => tag.isSelected)
                              ? controller.checkWrapHeight(true)
                              : 32.0,
                          color: AppColors.greyFEF,
                        ),
                        if (controller.sitesIsLoading.value) ...{
                          _loadingIndicator(),
                        } else ...{
                          Container(
                            alignment: Alignment.center,
                            child: const Padding(
                              padding: EdgeInsets.only(top: 4.0),
                              child: Icon(Icons.arrow_drop_down_outlined),
                            ),
                          ),
                        }
                      ],
                    ),
                  ),
                ],
              ),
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
                  'JobType'.tr,
                  style: const TextStyle(
                    color: Color(0xff333333),
                    fontWeight: FontWeight.w600,
                    fontSize: 14.0,
                  ),
                ),
              ],
            ),
          ),
          Obx(
            () => Container(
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
                        for (var tag in controller.jobTypeEntityList
                            .where((tag) => tag.isSelected))
                          Container(
                            margin: const EdgeInsets.only(
                                left: 3.0, top: 2.0, bottom: 1.0),
                            child: Chip(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    4.0), // Adjust the radius as needed
                              ),
                              onDeleted: () =>
                                  controller.onJobTypeItemChanged(tag),
                              backgroundColor: AppColors.green8DB,
                              deleteIcon: const Icon(
                                Icons.close,
                                color: AppColors.grey5F5,
                                size: 14.0,
                              ),
                              label: AppText.primary(
                                tag.name,
                                fontWeight: FontWeightType.regular,
                                color: AppColors.grey5F5,
                              ),
                            ),
                          ),
                        TextFormField(
                          controller: controller.jobTypeTextEditingController,
                          textAlign: TextAlign.start,
                          autofocus: false,
                          onChanged: (value) async {
                            controller.onJobTypeSearchChanged(value);
                          },
                          onTap: () async {
                            showJobTypeDialog();
                          },
                          style: const TextStyle(
                              color: AppColors.black333, fontSize: 12.0),
                          decoration: InputDecoration(
                            filled: false,
                            isDense: true,
                            hintText: controller.jobTypeEntityList
                                    .any((tag) => tag.isSelected)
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
                          height: controller.jobTypeEntityList
                                  .any((tag) => tag.isSelected)
                              ? controller.checkWrapHeight(true)
                              : 32.0,
                          color: AppColors.greyFEF,
                        ),
                        if (controller.jobTypeIsLoading.value) ...{
                          _loadingIndicator(),
                        } else ...{
                          Container(
                            alignment: Alignment.center,
                            child: const Padding(
                              padding: EdgeInsets.only(top: 4.0),
                              child: Icon(Icons.arrow_drop_down_outlined),
                            ),
                          ),
                        }
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tradeWidget() {
    return Expanded(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(top: 5, bottom: 5),
            child: Row(
              children: <Widget>[
                Text(
                  'Trade'.tr,
                  style: const TextStyle(
                    color: Color(0xff333333),
                    fontWeight: FontWeight.w600,
                    fontSize: 14.0,
                  ),
                ),
              ],
            ),
          ),
          Obx(
            () => Container(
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
                        for (var tag in controller.jobTradeEntityList
                            .where((tag) => tag.isSelected))
                          Container(
                            margin: const EdgeInsets.only(
                                left: 3.0, top: 2.0, bottom: 1.0),
                            child: Chip(
                              backgroundColor: AppColors.green8DB,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    4.0), // Adjust the radius as needed
                              ),
                              onDeleted: () {
                                controller.onJobTradeItemChanged(tag);
                              },
                              deleteIcon: const Icon(
                                Icons.close,
                                color: AppColors.grey5F5,
                                size: 14.0,
                              ),
                              label: AppText.primary(
                                tag.name,
                                fontWeight: FontWeightType.regular,
                                color: AppColors.grey5F5,
                              ),
                            ),
                          ),
                        TextFormField(
                          controller: controller.tradeTextEditingController,
                          textAlign: TextAlign.start,
                          onChanged: (value) async {
                            controller.onJobTradeSearchChanged(value);
                          },
                          autofocus: false,
                          onTap: () async {
                            showTradeDialog();
                          },
                          cursorColor: AppColors.black333,
                          style: const TextStyle(
                              color: AppColors.black333, fontSize: 12.0),
                          decoration: InputDecoration(
                            filled: false,
                            isDense: true,
                            hintText: controller.jobTradeEntityList
                                    .any((tag) => tag.isSelected)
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
                          height: controller.jobTradeEntityList
                                  .any((tag) => tag.isSelected)
                              ? controller.checkWrapHeight(true)
                              : 32.0,
                          color: AppColors.greyFEF,
                        ),
                        if (controller.tradeIsLoading.value) ...{
                          _loadingIndicator(),
                        } else ...{
                          Container(
                            alignment: Alignment.center,
                            child: const Padding(
                              padding: EdgeInsets.only(top: 4.0),
                              child: Icon(Icons.arrow_drop_down_outlined),
                            ),
                          ),
                        }
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _assetsClassWidget() {
    return Expanded(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(top: 5, bottom: 5),
            child: Row(
              children: <Widget>[
                Text(
                  'Assets Class'.tr,
                  style: const TextStyle(
                    color: Color(0xff333333),
                    fontWeight: FontWeight.w600,
                    fontSize: 14.0,
                  ),
                ),
              ],
            ),
          ),
          Obx(
            () => Container(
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
                        for (var tag in controller.assetsClassEntityList
                            .where((tag) => tag.isSelected))
                          Container(
                            margin: const EdgeInsets.only(
                                left: 3.0, top: 2.0, bottom: 1.0),
                            child: Chip(
                              backgroundColor: AppColors.green8DB,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    4.0), // Adjust the radius as needed
                              ),
                              onDeleted: () =>
                                  controller.onAssetsClassItemChanged(tag),
                              deleteIcon: const Icon(
                                Icons.close,
                                color: AppColors.grey5F5,
                                size: 14.0,
                              ),
                              label: AppText.primary(
                                tag.name,
                                fontWeight: FontWeightType.regular,
                                color: AppColors.grey5F5,
                              ),
                            ),
                          ),
                        TextFormField(
                          controller:
                              controller.assetsClassTextEditingController,
                          textAlign: TextAlign.start,
                          onChanged: (value) async {
                            controller.onAssetsClassSearchChanged(value);
                          },
                          autofocus: false,
                          onTap: () async {
                            showAssetClassDialog();
                          },
                          style: const TextStyle(
                              color: AppColors.black333, fontSize: 12.0),
                          decoration: InputDecoration(
                            filled: false,
                            isDense: true,
                            hintText: controller.assetsClassEntityList
                                    .any((tag) => tag.isSelected)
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
                          height: controller.assetsClassEntityList
                                  .any((tag) => tag.isSelected)
                              ? controller.checkWrapHeight(true)
                              : 32.0,
                          color: AppColors.greyFEF,
                        ),
                        if (controller.assetsClassIsLoading.value) ...{
                          _loadingIndicator(),
                        } else ...{
                          Container(
                            alignment: Alignment.center,
                            child: const Padding(
                              padding: EdgeInsets.only(top: 4.0),
                              child: Icon(Icons.arrow_drop_down_outlined),
                            ),
                          ),
                        }
                      ],
                    ),
                  ),
                ],
              ),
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
              'Rules list'.tr,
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
                    ...controller.formRulesEntities.map((item) {
                      return InkWell(
                        onTap: () async {
                          await deleteDialog(item);
                        },
                        child: const SizedBox(
                          height: 48.0,
                          child: Icon(Icons.delete),
                        ),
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
            controller.findAllFormRules();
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
            controller.findAllFormRules();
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
            controller.findAllFormRules();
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
                        controller.findAllFormRules();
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
                        controller.findAllFormRules();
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
                        controller.findAllFormRules();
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
                        controller.findAllFormRules();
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
              controller.findAllFormRules();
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

  Widget _buildItemWidget({
    required CustomerEntity value,
    required Function(CustomerEntity) onCheckboxItemChanged,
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
                  Expanded(child: Text(value.name)),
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

  Widget _loadingIndicator() {
    return Container(
      width: 24.0,
      height: 24.0,
      margin: const EdgeInsets.only(top: 4.0),
      alignment: Alignment.center,
      child: const Center(
        child: CircularProgressIndicator(
          color: AppColors.black333,
          strokeWidth: 2.0,
        ),
      ),
    );
  }

  /// Function to build the list of DataColumns based on visibility
  List<DataColumn> get _buildDataColumns {
    List<DataColumn> columns = [];
    for (var column in controller.columnsVisibility) {
      if (column.isChecked.value) {
        columns.add(_formRuleDataColumn(column.name));
      }
    }
    return columns;
  }

  /// rules data rows
  List<DataRow> get _getCurrentPageRows {
    if (_allFormRulesData.isEmpty) {
      return [
        DataRow(
            cells: List.generate(
          _buildDataColumns.length,
          (index) => index == 3
              ? DataCell(
                  AppText.primary(
                    'No data to display.'.tr,
                    fontSize: 14.0,
                    fontWeight: FontWeightType.regular,
                    color: AppColors.blackE8E,
                  ),
                )
              : DataCell.empty,
        ))
      ];
    }
    return _allFormRulesData.map((item) {
      return DataRow(cells: _buildDataCells(item, context));
    }).toList();
  }

  /// Function to build the list of DataCells based on visibility
  List<DataCell> _buildDataCells(
      FormRulesEntity item, BuildContext parentContext) {
    List<DataCell> cells = [];
    final enableColumns = controller.columnsVisibility
        .where((name) => name.isChecked.value == true);
    for (var column in enableColumns) {
      String invoiceData;

      if (column.key == ConstantsAllSaleColumnKey.forms) {
        invoiceData = '${item.forms}';
      }
      if (column.key == ConstantsAllSaleColumnKey.jobType) {
        invoiceData = '${item.jobTypes}';
      }
      if (column.key == ConstantsAllSaleColumnKey.trade) {
        invoiceData = '${item.trades}';
      } else {
        invoiceData = item.toJson()[column.key].toString();
      }

      cells.add(
        _formRuleDataCell(
          invoiceData,
          item.id.toString(),
          column.key,
          item,
        ),
      );
    }
    return cells;
  }

  /// form rule data column
  DataColumn _formRuleDataColumn(String labelText) {
    return DataColumn(
      label: AppText.primary(
        labelText.tr,
        fontSize: 13.0,
        fontWeight: FontWeightType.semiBold,
        color: AppColors.todoTitle,
      ),
    );
  }

  /// rule data cell
  DataCell _formRuleDataCell(
    String invoiceNumber,
    String? invoiceId,
    String columnKey,
    FormRulesEntity entity,
  ) {
    final GlobalKey deleteButtonKey = GlobalKey();
    if (columnKey == ConstantsAllSaleColumnKey.forms) {
      int maxVisibleItems = 1;
      int hiddenItemCount = entity.forms.length - maxVisibleItems;
      return DataCell(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            ...entity.forms.take(maxVisibleItems).map((item) {
              return AppText.primary(
                item.name,
                fontSize: 13.0,
                fontWeight: FontWeightType.regular,
                color: AppColors.black54,
              );
            }),

            // If there are more than 5 items, show a "+X items" message
            if (entity.forms.length > maxVisibleItems)
              GestureDetector(
                key: deleteButtonKey,
                onTap: () {
                  showPopupOverlay(
                    context,
                    deleteButtonKey,
                    () {},
                    entity,
                    'forms',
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
    }
    if (columnKey == ConstantsAllSaleColumnKey.jobType) {
      int maxVisibleItems = 1;
      int hiddenItemCount = entity.jobTypes.length - maxVisibleItems;
      return DataCell(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            ...entity.jobTypes.take(maxVisibleItems).map((item) {
              return AppText.primary(
                item.name,
                fontSize: 13.0,
                fontWeight: FontWeightType.regular,
                color: AppColors.black54,
              );
            }),

            // If there are more than 5 items, show a "+X items" message
            if (entity.jobTypes.length > maxVisibleItems)
              GestureDetector(
                key: deleteButtonKey,
                onTap: () {
                  showPopupOverlay(
                    context,
                    deleteButtonKey,
                    () {},
                    entity,
                    'jobTypes',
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
    }
    if (columnKey == ConstantsAllSaleColumnKey.trade) {
      int maxVisibleItems = 1;
      int hiddenItemCount = entity.trades.length - maxVisibleItems;
      return DataCell(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            ...entity.trades.take(maxVisibleItems).map((item) {
              return AppText.primary(
                item.name,
                fontSize: 13.0,
                fontWeight: FontWeightType.regular,
                color: AppColors.black54,
              );
            }),

            // If there are more than 5 items, show a "+X items" message
            if (entity.trades.length > maxVisibleItems)
              GestureDetector(
                key: deleteButtonKey,
                onTap: () {
                  showPopupOverlay(
                    context,
                    deleteButtonKey,
                    () {},
                    entity,
                    'trades',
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
    }
    if (columnKey == ConstantsAllSaleColumnKey.assets) {
      int maxVisibleItems = 1;
      int hiddenItemCount = entity.assetClasses.length - maxVisibleItems;
      return DataCell(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            ...entity.assetClasses.take(maxVisibleItems).map((item) {
              return AppText.primary(
                item.name,
                fontSize: 13.0,
                fontWeight: FontWeightType.regular,
                color: AppColors.black54,
              );
            }),

            // If there are more than 5 items, show a "+X items" message
            if (entity.assetClasses.length > maxVisibleItems)
              GestureDetector(
                key: deleteButtonKey,
                onTap: () {
                  showPopupOverlay(
                    context,
                    deleteButtonKey,
                    () {},
                    entity,
                    'assetClasses',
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
    }
    if (columnKey == ConstantsAllSaleColumnKey.ruleName) {
      return DataCell(
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 470.0),
          child: AppText.primary(
            columnKey = invoiceNumber.tr,
            color: AppColors.green8DB,
            fontSize: 13.0,
            fontWeight: FontWeightType.regular,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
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
              color: columnKey == ConstantsAllSaleColumnKey.ruleName
                  ? AppColors.green8DB
                  : AppColors.grey30,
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

  Future<void> showCustomerDialog() async {
    RenderBox renderBox =
        controller.tagsTypeKey.currentContext!.findRenderObject() as RenderBox;
    Offset position = renderBox.localToGlobal(Offset.zero);
    Size size = renderBox.size;

    double screenWidth = Get.width;
    double dialogWidth = size.width + 80;

    double leftPosition = position.dx - (dialogWidth - size.width) / 2.0;
    controller.tagsFocusNode.requestFocus();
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
              child: SizedBox(
                width: dialogWidth,
                child: Dialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: SizedBox(
                    width: dialogWidth,
                    height: 120.0,
                    child: Obx(
                      () => ListView(
                        children: [
                          ...controller.customersEntityList
                              .map<Widget>((item) => _buildItemWidget(
                                    value: item,
                                    onCheckboxItemChanged: (item) {
                                      controller.onCustomerItemChanged(item);
                                    },
                                  )),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      barrierDismissible: true,
    );
  }

  Future<void> showSiteDialog() async {
    RenderBox renderBox =
        controller.siteTypeKey.currentContext!.findRenderObject() as RenderBox;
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
            left: leftPosition + 17,
            top: position.dy + size.height - 18.0,
            child: Material(
              color: Colors.transparent,
              child: SizedBox(
                width: dialogWidth,
                child: Dialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: SizedBox(
                    width: dialogWidth,
                    height: 120.0,
                    child: Obx(
                      () => ListView(
                        children: [
                          ...controller.siteEntityList
                              .map<Widget>((country) => _buildItemWidget(
                                    value: country,
                                    onCheckboxItemChanged: (item) {
                                      controller.onSiteItemChanged(item);
                                    },
                                  )),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      barrierDismissible: true,
    );
  }

  Future<void> deleteDialog(FormRulesEntity item) async {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4.0),
        ),
        child: Container(
          width: MediaQuery.of(context).size.width * 0.4,
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppText.primary(
                      fontWeight: FontWeightType.bold,
                      fontSize: 20.0,
                      color: AppColors.black54,
                      'Confirm Delete'.tr),
                  const Spacer(),
                  InkWell(
                      onTap: () => Get.back(),
                      child: const Icon(
                        Icons.close,
                        color: AppColors.grey77,
                        size: 20.0,
                      )),
                ],
              ),
              gapH12,
              const Divider(height: 2.0),
              gapH24,
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.max,
                children: [
                  AppText.primary(
                      color: AppColors.black333,
                      fontSize: 13.0,
                      fontWeight: FontWeightType.regular,
                      'Are you sure you want to delete this rule?'.tr),
                  AppText.primary(
                      color: AppColors.black333,
                      fontSize: 13.0,
                      fontWeight: FontWeightType.regular,
                      'if this rule is deleted, the selected forms will not appear on newly created jobs.'
                          .tr),
                ],
              ),
              gapH36,
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  PrimaryButton(
                    color: AppColors.greyFEF,
                    width: 80.0,
                    textColor: AppColors.black333,
                    title: 'Cancel'.tr,
                    onPressed: () {
                      Get.back();
                    },
                  ),
                  gapW12,
                  PrimaryButton(
                    color: AppColors.red513,
                    width: 80.0,
                    title: 'Delete'.tr,
                    onPressed: () async {
                      Get.back();
                      await controller.deleteFromRule(item);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showPopupOverlay(BuildContext context, GlobalKey buttonKey,
      VoidCallback onDeletePressed, FormRulesEntity entity, String listType) {
    popupOverlay();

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
            popupOverlay();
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
                              if (listType == 'forms') ...{
                                ...entity.forms.skip(1).map((item) {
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
                                        item.name,
                                        fontSize: 13.0,
                                        fontWeight: FontWeightType.regular,
                                        color: AppColors.black54,
                                      ),
                                      gapW12,
                                    ],
                                  );
                                }),
                              },
                              if (listType == 'jobTypes') ...{
                                ...entity.jobTypes.skip(1).map((item) {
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
                                        item.name,
                                        fontSize: 13.0,
                                        fontWeight: FontWeightType.regular,
                                        color: AppColors.black54,
                                      ),
                                      gapW12,
                                    ],
                                  );
                                }),
                              },
                              if (listType == 'trades') ...{
                                ...entity.trades.skip(1).map((item) {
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
                                        item.name,
                                        fontSize: 13.0,
                                        fontWeight: FontWeightType.regular,
                                        color: AppColors.black54,
                                      ),
                                      gapW12,
                                    ],
                                  );
                                }),
                              } else ...{
                                ...entity.assetClasses.skip(1).map((item) {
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
                                        item.name,
                                        fontSize: 13.0,
                                        fontWeight: FontWeightType.regular,
                                        color: AppColors.black54,
                                      ),
                                      gapW12,
                                    ],
                                  );
                                }),
                              }
                            ],
                          ),
                        ),
                      ),
                      CustomPaint(
                        size: const Size(18.0, 10.0),
                        painter: TrianglePainter(color: AppColors.white),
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

  void popupOverlay() {
    if (controller.overlayEntry != null) {
      controller.overlayEntry!.remove();
      controller.overlayEntry = null;
    }
  }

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
              child: SizedBox(
                width: dialogWidth,
                child: Dialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: SizedBox(
                    width: dialogWidth,
                    height: 120.0,
                    child: Obx(
                      () => ListView(
                        children: [
                          ...controller.jobTypeEntityList
                              .map<Widget>((country) => _buildItemWidget(
                                    value: country,
                                    onCheckboxItemChanged: (item) {
                                      controller.onJobTypeItemChanged(item);
                                    },
                                  )),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      barrierDismissible: true,
    );
  }

  void showTradeDialog() {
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
              child: SizedBox(
                width: dialogWidth,
                child: Dialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: SizedBox(
                    width: dialogWidth,
                    height: 120.0,
                    child: Obx(
                      () => ListView(
                        children: [
                          ...controller.jobTradeEntityList
                              .map<Widget>((country) => _buildItemWidget(
                                    value: country,
                                    onCheckboxItemChanged: (item) {
                                      controller.onJobTradeItemChanged(item);
                                    },
                                  )),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      barrierDismissible: true,
    );
  }

  void showAssetClassDialog() {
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
              child: SizedBox(
                width: dialogWidth,
                child: Dialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: SizedBox(
                    width: dialogWidth,
                    height: 120.0,
                    child: Obx(
                      () => ListView(
                        children: [
                          ...controller.assetsClassEntityList
                              .map<Widget>((country) => _buildItemWidget(
                                    value: country,
                                    onCheckboxItemChanged: (item) {
                                      controller.onAssetsClassItemChanged(item);
                                    },
                                  )),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      barrierDismissible: true,
    );
  }
}
