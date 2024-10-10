import 'package:direct_sale/app/config/app_colors.dart';
import 'package:direct_sale/app/config/app_constant.dart';
import 'package:direct_sale/app/config/app_enum.dart';
import 'package:direct_sale/app/config/app_icon.dart';
import 'package:direct_sale/app/services/app_get_view_stateful.dart';
import 'package:direct_sale/app/utils/app_extensions.dart';
import 'package:direct_sale/app/utils/sizes.dart';
import 'package:direct_sale/generated/locales.g.dart';
import 'package:direct_sale/presentation/home/all_sale/all_sale_controller.dart';
import 'package:direct_sale/presentation/widgets/app_text.dart';
import 'package:direct_sale/presentation/widgets/button/primary_button.dart';
import 'package:direct_sale/presentation/widgets/popup/calendar_date.dart';
import 'package:direct_sale/presentation/widgets/textfield/datetime_textfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DateFilterDropdown extends GetStatefulWidget<AllSaleController> {
  const DateFilterDropdown({super.key, required this.onSelect});

  final VoidCallback onSelect;

  @override
  State<DateFilterDropdown> createState() => _DateFilterDropdownState();
}

class _DateFilterDropdownState extends State<DateFilterDropdown> {
  AllSaleController get controller => widget.controller;
  OverlayEntry? _overlayEntry;
  OverlayEntry? _calendarOverlayEntry;

  /// Text editing controller
  TextEditingController get _fromDateController =>
      controller.fromDateController;

  TextEditingController get _toDateController => controller.toDateController;

  /// Keys
  final GlobalKey _calendarKey = GlobalKey();

  /// Validations
  var siteValidationState = RxBool(false);

  /// Date
  final _fromDate = Rx<DateTime?>(DateTime.now());

  set fromDate(DateTime? value) {
    _fromDate.value = value;
    if (value != null) {
      _fromDateController.text = value.toDateString();
    } else {
      _fromDateController.text = '';
    }
  }

  final _toDate = Rx<DateTime?>(DateTime.now());

  set toDate(DateTime? value) {
    _toDate.value = value;
    if (value != null) {
      _toDateController.text = value.toDateString();
    } else {
      _toDateController.text = '';
    }
  }

  /// Error
  var fromDateError = RxnString();

  String? get _fromDateError => fromDateError.value;

  var toDateError = RxnString();

  String? get _toDateError => toDateError.value;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggleDropdown,
      child: Container(
        key: controller.filterKey,
        padding: const EdgeInsets.only(left: 8, top: 6, bottom: 6, right: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            AppIcon.iconCalendar.widget(),
            gapW5,
            Obx(() {
              return Flexible(
                child: AppText.primaryButton(
                  controller.selectedFilter.value == Filter.custom
                      ? '${_fromDateController.text} - ${_toDateController.text}'
                      : controller.filters[controller.selectedFilter.value]!,
                  color: AppColors.grey30,
                  fontSize: 13,
                  fontWeight: FontWeightType.semiBold,
                ),
              );
            }),
            gapW5,
            const Icon(
              Icons.arrow_drop_down,
              color: AppColors.grey30,
              size: 20,
            )
          ],
        ),
      ),
    );
  }

  void _toggleDropdown() {
    if (_overlayEntry == null) {
      _overlayEntry = openDropdown();
      Overlay.of(context).insert(_overlayEntry!);
    } else {
      _overlayEntry?.remove();
      _overlayEntry = null;
    }
  }

  void _onClickingOutSide() {
    _toggleDropdown();
    if (widget.controller.selectedFilter.value == Filter.custom &&
        (widget.controller.fromDateController.text.isEmpty ||
            widget.controller.toDateController.text.isEmpty)) {
      widget.controller.selectedFilter.value =
          widget.controller.copySelectedFilter;
    }
  }

  void removeOverlay() {
    if (_overlayEntry != null) {
      _overlayEntry!.remove();
      _overlayEntry = null;
    }
  }

  OverlayEntry? openDropdown() {
    removeOverlay();

    // Create the overlay entry
    _overlayEntry = OverlayEntry(
      builder: (context) => GestureDetector(
        onTap: () {
          _onClickingOutSide();
        }, // Dismiss on tap outside
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            // Get button position and size using a key
            final RenderBox? buttonRenderBox =
            controller.filterKey.currentContext?.findRenderObject()
            as RenderBox?;

            if (buttonRenderBox == null) {
              return const SizedBox();
            }

            final buttonSize = buttonRenderBox.size;
            final buttonPosition = buttonRenderBox.localToGlobal(Offset.zero);

            final double screenWidth = MediaQuery.of(context).size.width;
            final double screenHeight = MediaQuery.of(context).size.height;

            final double availableHeightBelowButton =
                screenHeight - (buttonPosition.dy + buttonSize.height);

            final double dropdownMaxHeight = availableHeightBelowButton > 200
                ? availableHeightBelowButton - 20
                : 200; // Ensure minimum dropdown height

            final double dropdownWidth = (screenWidth - buttonPosition.dx < 320)
                ? screenWidth - buttonPosition.dx - 10 // Subtract some padding
                : 320;

            return Stack(
              children: [
                Container(
                  color: Colors.transparent,
                  width: double.infinity,
                  height: double.infinity,
                ),
                // Position dropdown relative to the button
                Positioned(
                  left: buttonPosition.dx,
                  top: buttonPosition.dy + buttonSize.height,
                  width: dropdownWidth, // Dynamically adjust dropdown width
                  child: ConstrainedBox(
                    // Constrain dropdown height based on available space
                    constraints: BoxConstraints(
                      maxHeight: dropdownMaxHeight, // Maximum height for dropdown
                    ),
                    child: Material(
                      elevation: 4,
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(5),
                      child: ListView(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        children: controller.filters.keys.map((item) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 12),
                            child: getFilterItems(item),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );

    // Insert the overlay into the screen
    Overlay.of(context).insert(_overlayEntry!);

    return _overlayEntry;
  }


  Widget getFilterItems(Filter item) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        GestureDetector(
          onTap: () {
            _selectFilter(item);
          },
          child: Row(
            children: [
              SizedBox(
                width: 20,
                height: 20,
                child: Radio(
                  groupValue: controller.selectedFilter.value,
                  activeColor: AppColors.cyanShade30,
                  value: item,
                  onChanged: (filter) {
                    _selectFilter(item);
                  },
                ),
              ),
              gapW8,
              Text(controller.filters[item]!),
            ],
          ),
        ),
        if (controller.selectedFilter.value == Filter.custom &&
            item == Filter.custom) ...[
          Container(
            // padding: const EdgeInsets.all(8.0),
            margin: const EdgeInsets.only(left: 26, bottom: 16, top: 8),
            child: Column(
              children: [
                DateTimeTextField(
                  controller: _fromDateController,
                  titleText: LocaleKeys.from_from.tr,
                  hintText: LocaleKeys.dateHint_date_hint.tr,
                  isRequired: true,
                  isCanClear: false,
                  onSelectPressed: () => _toggleCalendarOverlay(true),
                  errorText: _fromDateError,
                  height: _fromDateError != null ? 65 : 40,
                  key: _calendarKey,
                ),
                gapH8,
                DateTimeTextField(
                  controller: _toDateController,
                  titleText: LocaleKeys.to_to.tr,
                  hintText: LocaleKeys.dateHint_date_hint.tr,
                  isRequired: true,
                  isCanClear: false,
                  onSelectPressed: () => _toggleCalendarOverlay(false),
                  errorText: _toDateError,
                  height: _toDateError != null ? 65 : 40,
                ),
              ],
            ),
          ),
          Container(
            alignment: Alignment.topLeft,
            child: PrimaryButton(
              width: 80,
              height: 32,
              title: LocaleKeys.apply_apply.tr,
              onPressed: () {
                setState(() {
                  if (_fromDateController.text.isEmpty) {
                    fromDateError.value = 'Field is required';
                    _overlayEntry?.remove();
                    _overlayEntry = openDropdown();
                    Overlay.of(context).insert(_overlayEntry!);
                  }
                  if (_toDateController.text.isEmpty) {
                    toDateError.value = 'Field is required';
                    _overlayEntry?.remove();
                    _overlayEntry = openDropdown();
                    Overlay.of(context).insert(_overlayEntry!);
                  }
                  if (_fromDateController.text.isNotEmpty &&
                      _toDateController.text.isNotEmpty) {
                    fromDateError.value = null;
                    toDateError.value = null;
                    _resetPage();
                    controller.selectedFilter.value = Filter.custom;
                    widget.onSelect();
                    _toggleDropdown();
                  }
                });
              },
            ),
          ),
        ],
      ],
    );
  }

  void _selectFilter(Filter filter) {
    setState(() {
      controller.selectedFilter.value = filter;

      if (filter != Filter.custom) {
        controller.copySelectedFilter = filter;
        _resetPage();
        widget.onSelect();
      }

      _toggleDropdown();
      if (filter == Filter.custom) {
        _toggleDropdown();
      }
    });
    controller.resetDateFields();
  }

  void _resetPage() {
    controller.currentPage.value = PageConstants.defaultPageNumber;
    controller.rowsPerPage.value = PageConstants.defaultPageSize;
  }

  void _toggleCalendarOverlay(bool isFromDate) {
    if (_calendarOverlayEntry == null) {
      _calendarOverlayEntry = openCalendarOverlay(isFromDate);
      Overlay.of(context).insert(_calendarOverlayEntry!);
    } else {
      _calendarOverlayEntry?.remove();
      _calendarOverlayEntry = null;
    }
  }

  OverlayEntry openCalendarOverlay(bool isFromDate) {
    final RenderBox renderBox =
        _calendarKey.currentContext?.findRenderObject() as RenderBox;
    final Offset offset = renderBox.localToGlobal(Offset.zero);
    final Size size = renderBox.size;

    return OverlayEntry(
      builder: (context) => Stack(
        children: [
          GestureDetector(
            onTap: () {
              _toggleCalendarOverlay(true);
            },
            child: Container(
              color: Colors.transparent,
            ),
          ),
          Positioned(
            left: offset.dx,
            top: offset.dy + size.height,
            width: 500.0,
            child: Material(
              elevation: 4,
              color: AppColors.white,
              borderRadius: BorderRadius.circular(5),
              child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxHeight: 368, // Adjust the height to allow scrolling
                  ),
                  child: isFromDate ? showFromDate() : showToDate()),
            ),
          ),
        ],
      ),
    );
  }

  Widget showFromDate() {
    return ShowCalendar(
      selectedDate: _fromDate.value ?? DateTime.now(),
      maximumDate: DateTime.now().add(const Duration(days: 1825)),
      onActiveActionPressed: (DateTime selectedDate) {
        fromDate = selectedDate;
        _toggleCalendarOverlay(true);
      },
    );
  }

  Widget showToDate() {
    return ShowCalendar(
      selectedDate: _toDate.value ?? DateTime.now(),
      maximumDate: DateTime.now().add(const Duration(days: 1825)),
      startDate: _fromDate.value,
      onActiveActionPressed: (DateTime selectedDate) {
        toDate = selectedDate;
        _toggleCalendarOverlay(false);
      },
    );
  }

  @override
  void dispose() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    _calendarOverlayEntry?.remove();
    _calendarOverlayEntry = null;
    super.dispose();
  }
}
