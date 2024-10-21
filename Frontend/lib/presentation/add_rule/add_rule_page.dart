import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_form_deployment/app/config/app_colors.dart';
import 'package:smart_form_deployment/app/config/app_icon.dart';
import 'package:smart_form_deployment/app/services/app_get_view_stateful.dart';
import 'package:smart_form_deployment/presentation/custom_widget/add_form_button.dart';
import 'package:smart_form_deployment/presentation/custom_widget/app_text_builder.dart';
import 'package:smart_form_deployment/presentation/custom_widget/custom_drop_down.dart';
import 'package:smart_form_deployment/presentation/custom_widget/tag_select_widget.dart';
import 'package:smart_form_deployment/presentation/custom_widget/text_field_no_drop_down.dart';
import 'package:smart_form_deployment/presentation/model/drop_down_item.dart';
import 'package:smart_form_deployment/presentation/custom_widget/error_notification.dart';
import 'package:smart_form_deployment/presentation/custom_widget/radio_group_select.dart';
import 'package:smart_form_deployment/presentation/widgets/app_text.dart';

import '../../app/services/responsive.dart';
import '../../app/utils/widget_extension.dart';
import '../../di/client_module.dart';
import '../add_rule/add_form/add_form_pop_up.dart';
import '../custom_widget/bottom_nav_bar.dart';
import '../custom_widget/overlay_manager.dart';
import 'add_rule_controller.dart';

class AddRulePage extends GetStatefulWidget<AddRuleController> {
  const AddRulePage({super.key});

  @override
  State<AddRulePage> createState() => _AddRulePageState();
}

class _AddRulePageState extends State<AddRulePage> with ClientModule {
  AddRuleController get addRuleController => widget.controller;
  late ScrollController _scrollController;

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
          // Handle cancel action here
        },
        addLabel: 'Add',
        onAddPressed: () {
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
        _buildActionColumn('Customer', addRuleController.selectedCustomer,
            addRuleController.isDropdownCustomerOpen, FieldKey.customer),
        const SizedBox(width: 25),
        _buildActionColumn(
          'Site',
          addRuleController.selectedSite,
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
      title,
      isMandatory: true,
      child: _buildTextEditAssetSection(),
    );
  }

  Widget _buildTextFieldWithDropdown(
    RxString textRx,
    RxBool dropDownIcon,
    String hintText,
    FieldKey key,
  ) {
    final GlobalKey dropdownKey = GlobalKey();
    RxBool isLoading = false.obs; // Add loading state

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
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center, // Center vertically
          children: [
            Expanded(
              child: Obx(() {
                return TextField(
                  controller: TextEditingController(text: textRx.value),
                  decoration: InputDecoration(
                    hintText: hintText,
                    border: InputBorder.none,
                    hintStyle: AppTextBuilder.buildTextStyle(AppColors.grey60),
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 12,
                    ),
                    suffixIcon: textRx.value.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              textRx.value = ''; // Clear the text
                            },
                          )
                        : null, // Only show the clear icon when there's text
                  ),
                  style: AppTextBuilder.buildTextStyle(AppColors.black),
                  cursorColor: AppColors.black,
                  readOnly: false,
                  onTap: () {
                    _handleDropdownTap(
                      dropdownKey,
                      context,
                      textRx,
                      dropDownIcon,
                      key,
                    );
                  },
                  onChanged: (value) {
                    textRx.value = value; // Update observable on text change
                  },
                );
              }),
            ),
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
                      textRx,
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
    );
  }

  void _handleDropdownTap(GlobalKey dropdownKey, BuildContext context,
      RxString value, RxBool dropdownIcon, FieldKey key) {
    addRuleController.setOffAnotherDropDown(key);
    OverlayManager().overlayDropDownWidget.showOverlay(
          menu: MenuDropDown.single,
          context: context,
          buttonKey: dropdownKey,
          items: mockItems(),
          onItemSelect: (selectedItem, isCheck) {
            value.value = selectedItem.title;
            dropdownIcon.value = false;
          },
        );
  }

// Specific method for building the asset section
  Widget _buildTextEditAssetSection() {
    return _buildTextFieldWithDropdown(
      addRuleController.selectedAsset,
      addRuleController.isDropdownCustomerOpen,
      'Select options',
      FieldKey.asset,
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
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            AppTextBuilder.textViewTrigger('Job Forms'),
            const SizedBox(width: 3),
            AppTextBuilder.semiBoldTitle('(5)', AppColors.grey30),
          ],
        ),
        const SizedBox(width: 10),
        AddFormsButton(
          onPressed: () async {
            await showDialog(
              context: context,
              builder: (BuildContext context) {
                return AddFormPopUp(
                  onAddForm: (formList) {
                    print('selected form list: ${formList.length}');
                  },
                );
              },
            );
          },
        ),
      ],
    );
  }

  Widget _buildActionColumn(
      String title, RxString value, RxBool isDropDownOpen, FieldKey key) {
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

  Widget _showErrorTextRuleName() {
    return Obx(() => Visibility(
          visible: addRuleController.isRuleNameError.value,
          // Show if there is an error
          child: Column(
            children: [
              const SizedBox(
                height: 5,
              ),
              AppText.primary(
                addRuleController.errorMessage.value,
                fontWeight: FontWeightType.regular,
                fontSize: 11,
                color: AppColors.red,
              ),
            ],
          ),
        ));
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
