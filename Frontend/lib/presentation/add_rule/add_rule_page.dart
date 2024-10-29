import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_form_deployment/app/config/app_colors.dart';
import 'package:smart_form_deployment/app/config/app_icon.dart';
import 'package:smart_form_deployment/app/services/app_get_view_stateful.dart';
import 'package:smart_form_deployment/domain/entity/rule_entity.dart';
import 'package:smart_form_deployment/presentation/add_rule/add_form/add_form_controller.dart';
import 'package:smart_form_deployment/presentation/custom_widget/add_form_button.dart';
import 'package:smart_form_deployment/presentation/custom_widget/app_text_builder.dart';
import 'package:smart_form_deployment/presentation/custom_widget/custom_drop_down.dart';
import 'package:smart_form_deployment/presentation/custom_widget/error_notification.dart';
import 'package:smart_form_deployment/presentation/custom_widget/radio_group_select.dart';
import 'package:smart_form_deployment/presentation/custom_widget/tag_select_widget.dart';
import 'package:smart_form_deployment/presentation/custom_widget/text_field_no_drop_down.dart';
import 'package:smart_form_deployment/presentation/widgets/app_text.dart';

import '../../app/config/app_enum.dart';
import '../../app/services/responsive.dart';
import '../../di/client_module.dart';
import '../../domain/entity/company_form_entity.dart';
import '../add_rule/add_form/add_form_pop_up.dart';
import '../custom_widget/bottom_nav_bar.dart';
import '../custom_widget/overlay_manager.dart';
import '../custom_widget/table_common_widget.dart';
import 'add_rule_controller.dart';

class AddRulePage extends GetStatefulWidget<AddRuleController> {
  const AddRulePage({
    super.key,
    this.onRuleCreated,
  });

  @override
  State<AddRulePage> createState() => _AddRulePageState();
  final Function(RuleEntity?)? onRuleCreated;
}

class _AddRulePageState extends State<AddRulePage> with ClientModule {
  AddRuleController get addRuleController => widget.controller;
  late ScrollController _scrollController;

  List<CompanyFormEntity> get _formList => addRuleController.formList.toList();

  int get _jobForm => _formList.length;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(() {
      OverlayManager().overlayDropDownWidget.removeOverlay();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
            child: Column(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      addRuleController.handleTouchOutside();
                    },
                    child: Responsive(
                      mobile: _buildMainScreen(),
                      tablet: _buildMainScreen(),
                      desktop: _buildMainScreen(),
                      key: UniqueKey(),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: BottomNavBar(
        cancelLabel: 'Cancel',
        onCancelPressed: () {
          addRuleController.resetAllFields(false);
        },
        addLabel: 'Add',
        onAddPressed: () async {
          await addRuleController.addRule((RuleEntity entity) {
            widget.onRuleCreated?.call(entity);
          });
          // Handle add action here
        },
      ),
    );
  }

  Widget _buildMainScreen() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Add Rule
          AppTextBuilder.boldTitle('Add Rule'),
          const SizedBox(height: 20),
          // Rule Name
          AppTextBuilder.semiBoldWithMandatory('Rule Name'),
          const SizedBox(height: 12),
          // Rule Name edit text
          RuleNameTextField(
            controller: addRuleController.editRuleNameController,
            isError: addRuleController.isRuleNameError,
            validateRuleName: addRuleController.validateRuleName,
            onClearPress: addRuleController.onPress,
          ),
          const SizedBox(height: 5),
          // Note for rulesName
          AppTextBuilder.titleNote(),
          const SizedBox(height: 20),
          // Check If section
          _buildCheckIfSection(),
          const SizedBox(height: 20),
          // Action section
          _buildActionAssignFormsSection(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // Method for creating the Job Type and Trade row
  Widget _buildJobTypeAndTradeRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildColumn('Trade',
            child: const TagSelectorWidget(
              fieldKey: FieldKey.trade,
            )),
        const SizedBox(width: 25),
        _buildColumn(
          'Job Types',
          child: const TagSelectorWidget(
            fieldKey: FieldKey.jobType,
          ),
        ),
      ],
    );
  }

  // Method for creating the Job Type and Trade row
  Widget _buildCustomerAndSiteRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildActionColumn(
          'Customer',
          addRuleController.selectedCustomerName,
          addRuleController.isDropdownCustomerOpen,
          FieldKey.customer,
        ),
        const SizedBox(width: 25),
        _buildActionColumn(
          'Site',
          addRuleController.selectedSiteName,
          addRuleController.isDropDownSiteOpen,
          FieldKey.site,
        ),
      ],
    );
  }

  // Method for creating the Asset Class row
  Widget _buildAssetClassRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildAssetField('Asset Class'),
      ],
    );
  }

  // Method for creating a Column for Asset
  Widget _buildAssetField(String title) {
    return _buildColumn(
      'Assets Class',
      child: const TagSelectorWidget(
        fieldKey: FieldKey.asset,
      ),
    );
  }

  Widget _buildTextFieldWithDropdown(
    RxString textRx,
    RxBool dropDownIcon,
    String hintText,
    FieldKey key,
  ) {
    final GlobalKey dropdownKey = GlobalKey();
    RxBool isLoading = false.obs; // Observable loading state
    Timer? debounceTimer; // Timer for debounce

    return GestureDetector(
      onTap: () {
        addRuleController.handleTouchOutside();
      },
      child: Container(
        key: dropdownKey,
        decoration: BoxDecoration(
          border: Border.all(
            color: _getErrorStateOfAsset(key),
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(6),
          color: Colors.white,
        ),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Obx(() {
                  return TextField(
                    controller: TextEditingController(text: textRx.value),
                    decoration: InputDecoration(
                      isDense: true,
                      hintText: hintText,
                      border: InputBorder.none,
                      hintStyle:
                          AppTextBuilder.buildTextStyle(AppColors.grey60),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 14),
                      suffixIcon: textRx.value.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                textRx.value = ''; // Clear the text
                                addRuleController.onClearSingleOption(key);
                              },
                            )
                          : null,
                    ),
                    style: AppTextBuilder.buildTextStyle(AppColors.black),
                    cursorColor: AppColors.black,
                    onTap: () {
                      _handleDropdownTap(
                        dropdownKey,
                        context,
                        dropDownIcon,
                        key,
                      );
                    },
                    onChanged: (value) {
                      textRx.value = value; // Update observable on text change

                      // Debounce logic with loading indicator
                      debounceTimer?.cancel(); // Cancel any existing timer
                      debounceTimer =
                          Timer(const Duration(milliseconds: 300), () async {
                        isLoading.value = true; // Show loading icon

                        // Perform search based on field key
                        if (key == FieldKey.customer) {
                          await addRuleController.getCustomerList(value);
                        } else {
                          await addRuleController.getSites(value);
                        }

                        isLoading.value =
                            false; // Hide loading icon after search completes
                      });
                    },
                  );
                }),
              ),

              // Divider between TextField and Icon
              Container(
                width: 1.5,
                color: Colors.grey[300],
              ),

              // Icon Section
              Obx(() {
                return GestureDetector(
                  onTap: () {
                    if (dropDownIcon.value) {
                      dropDownIcon.value = false;
                      OverlayManager().overlayDropDownWidget.removeOverlay();
                    } else {
                      dropDownIcon.value = true;
                      _handleDropdownTap(
                        dropdownKey,
                        context,
                        dropDownIcon,
                        key,
                      );
                    }
                  },
                  child: isLoading.value
                      ? const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: CircularProgressIndicator(
                            backgroundColor: AppColors.grey30,
                            strokeWidth: 2.0,
                          ),
                        )
                      : Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Icon(
                            dropDownIcon.value
                                ? Icons.arrow_drop_up
                                : Icons.arrow_drop_down,
                          ),
                        ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  void _handleDropdownTap(GlobalKey dropdownKey, BuildContext context,
      RxBool dropdownIcon, FieldKey key) {
    addRuleController.setOffAnotherDropDown(key);
    OverlayManager().overlayDropDownWidget.showOverlay(
          fieldKey: key,
          menu: MenuDropDown.single,
          context: context,
          buttonKey: dropdownKey,
          items: addRuleController.getDropdownList(key),
          onItemSelect: (selectedItem, isCheck) {
            dropdownIcon.value = false;
            addRuleController.onSingleChoiceSelected(key, selectedItem);
          },
        );
  }

// Specific method for text view with an option
  Widget _textViewWithAnOption(
      RxString value, RxBool isDropDownOpen, FieldKey key) {
    return _buildTextFieldWithDropdown(
      value,
      isDropDownOpen,
      'Select an option',
      key,
    );
  }

  Widget _buildCheckIfSection() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTextBuilder.textViewAction('CHECK IF'),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTextBuilder.textViewTrigger('Triggers Event'),
              const SizedBox(height: 10),
              RadioGroupSelect(
                  key: UniqueKey(),
                  onOptionSelected: (RadioOption selectedOption) {
                    addRuleController.updateSelection(selectedOption);
                  }),
              const SizedBox(height: 10),
              // JobType/Asset will be visible depends on when user selection
              Obx(() => Visibility(
                    visible: !addRuleController.isAssetVisible.value,
                    // Observe the controller's value
                    child: _buildJobTypeAndTradeRow(),
                  )),
              Obx(() => Visibility(
                    visible: addRuleController.isAssetVisible.value,
                    // Observe the controller's value
                    child: _buildAssetClassRow(),
                  )),
              Visibility(
                visible: false,
                child: ErrorNotification(
                    message: 'Please enter a value in at '
                        'least one of these condition fields.',
                    onPressed: () => {}),
              )
            ],
          ),
        ),
      ],
    );
  }

  // Method for building the Check If row Action and assign forms, Jobs Forms
  Widget _buildActionAssignFormsSection() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTextBuilder.textViewAction('ACTION'), // Action label
        const SizedBox(width: 20), // Space between action label and content
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTextBuilder.textViewTrigger('Assign forms to jobs belong to'),
              const SizedBox(height: 8),
              _buildCustomerAndSiteRow(),
              const SizedBox(height: 8),
              _buildNoteCustomerRow(),
              const SizedBox(height: 20),
              _buildJobFormsRow(),
              const SizedBox(height: 20),
              _buildFormTable(),
            ],
          ),
        ),
      ],
    );
  }

// Helper method to create the information row
  Widget _buildNoteCustomerRow() {
    return Row(
      children: [
        AppIcon.icInformation.widget(),
        const SizedBox(width: 5),
        Flexible(
          child: AppTextBuilder.semiBoldTitle(
            'Select the customer and site to apply the rules. '
            'If not specified, the rules will be applied to all customers and sites.',
            AppColors.grey30,
          ),
        ),
      ],
    );
  }

// Helper method to create the job forms row
  Widget _buildJobFormsRow() {
    return Obx(() => Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                AppTextBuilder.textViewTrigger('Job Forms'),
                const SizedBox(width: 3),
                AppTextBuilder.semiBoldTitle('($_jobForm)', AppColors.grey30),
              ],
            ),
            const SizedBox(width: 10),
            AddFormsButton(
              onPressed: () async {
                final controller = Get.find<AddFormController>();
                await controller.requestGetForms(
                    page: 1, pSize: 10, searchFilter: '');
                if (mounted) {
                  await showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AddFormPopUp(
                        onAddForm: (formList) {
                          addRuleController.onAddForm(formList);
                        },
                      );
                    },
                  );
                }
              },
            ),
          ],
        ));
  }

  final ScrollController _scrollHorizontal = ScrollController();
  final ScrollController _scrollVertical = ScrollController();

  /// form table
  /// form table
  Widget _buildFormTable() {
    return Obx(() => Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: AppColors.grey90,
              width: 1.0,
            ),
            borderRadius: BorderRadius.circular(3.0),
          ),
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
                    headingRowColor: WidgetStateColor.resolveWith(
                        (states) => AppColors.greyFEF),
                    horizontalMargin: 12,
                    dataRowMinHeight: 62.0,
                    dataRowMaxHeight: 62.0,
                    columnSpacing: 8,
                    columns: [
                      dataColumn(
                        value: 'Form Name',
                        width: 410, // 82
                        fontWeight: FontWeightType.semiBold,
                      ),
                      dataColumn(
                        value: 'Type',
                        width: 176,
                        fontWeight: FontWeightType.semiBold,
                      ),
                      dataColumn(
                        value: 'Required on Asset',
                        width: 218,
                        fontWeight: FontWeightType.semiBold,
                      ),
                      dataColumn(
                        value: 'Required on Visit',
                        width: 212,
                        fontWeight: FontWeightType.semiBold,
                      ),
                      dataColumn(
                        value: 'Show On',
                        width: 464,
                        fontWeight: FontWeightType.semiBold,
                      ),
                    ],
                    rows: _formList.isEmpty
                        ? [
                            const DataRow(cells: [
                              DataCell(
                                Center(
                                  child: Text(
                                    'No forms added yet.',
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                ),
                              ),
                              DataCell(Text('')),
                              DataCell(Text('')),
                              DataCell(Text('')),
                              DataCell(Text('')),
                            ])
                          ]
                        : _formList
                            .map((e) => DataRow(
                                  cells: [
                                    dataCell(
                                      value: e.name ?? '',
                                      width: 328,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    dataCell(
                                      value: e.type ?? '',
                                      width: 96,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    DataCell(
                                      SizedBox(
                                        width: 40,
                                        child: e.isAsset != null
                                            ? cellCheckBox(
                                                value: e.isAsset,
                                                onChanged: (v) {
                                                  addRuleController
                                                      .setSelectedAssets(
                                                          selected: v, form: e);
                                                })
                                            : const SizedBox.shrink(),
                                      ),
                                    ),
                                    DataCell(
                                      SizedBox(
                                        width: 40,
                                        child: e.isVisit != null
                                            ? cellCheckBox(
                                                value: e.isVisit,
                                                onChanged: (v) {
                                                  addRuleController
                                                      .setSelectedVisit(
                                                    selected: v,
                                                    form: e,
                                                  );
                                                })
                                            : const SizedBox.shrink(),
                                      ),
                                    ),
                                    DataCell(
                                      Row(
                                        children: [
                                          Expanded(
                                            child: e.showOnEntities != null
                                                ? Wrap(
                                                    crossAxisAlignment:
                                                        WrapCrossAlignment
                                                            .center,
                                                    runSpacing: 1,
                                                    spacing: 1,
                                                    children: [
                                                      // Display the chips in the row
                                                      ...e.showOnEntities!
                                                          .map((s) => Chip(
                                                                backgroundColor:
                                                                    AppColors
                                                                        .green8DB,
                                                                label: AppText
                                                                    .primary(
                                                                  s.name ?? '',
                                                                  fontSize:
                                                                      13.0,
                                                                  color: AppColors
                                                                      .whiteF5,
                                                                ),
                                                                shape:
                                                                    RoundedRectangleBorder(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              4), // Set the border radius here
                                                                ),
                                                                deleteIconColor:
                                                                    AppColors
                                                                        .whiteF5,
                                                                deleteIcon:
                                                                    const Icon(
                                                                  Icons.close,
                                                                  size: 14,
                                                                ),
                                                                onDeleted: () {
                                                                  addRuleController
                                                                      .onRemoveShowOn(
                                                                          e, s);
                                                                },
                                                              )),
                                                    ],
                                                  )
                                                : const SizedBox.shrink(),
                                          ),
                                          IconButton(
                                            onPressed: () {
                                              addRuleController.onRemoveForm(e);
                                            },
                                            icon: const Icon(
                                              Icons.delete,
                                              size: 18,
                                            ),
                                          )
                                        ],
                                      ),
                                    )
                                  ],
                                ))
                            .toList(),
                  ),
                ),
              ),
            ),
          ),
        ));
  }

  Widget _buildActionColumn(
    String title,
    RxString value,
    RxBool isDropDownOpen,
    FieldKey key,
  ) {
    return _buildColumn(
      title,
      child: _textViewWithAnOption(value, isDropDownOpen, key),
    );
  }

  Widget _buildColumn(String title,
      {bool isMandatory = false, required Widget child}) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          isMandatory
              ? AppTextBuilder.semiBoldWithMandatory(title)
              : AppTextBuilder.semiBoldTitle(title, AppColors.black),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }

  Color _getErrorStateOfAsset(FieldKey key) {
    if (key == FieldKey.asset) {
      return addRuleController.isAssetClassEmpty.value
          ? Colors.red
          : AppColors.grey90;
    } else {
      return AppColors.grey90;
    }
  }
}
