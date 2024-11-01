import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../app/config/app_colors.dart';
import '../../../data/mapper/form_mapper.dart';
import '../../../domain/entity/company_form_entity.dart';
import '../../../generated/locales.g.dart';
import '../../widgets/app_text.dart';

typedef OnSelectShowOn = Function(ShowOnEntity, bool);

class ShowOnWidget extends StatefulWidget {
  const ShowOnWidget({
    super.key,
    required this.onSelectShowOn,
    required this.selectedShowOns,
  });

  final List<ShowOnEntity> selectedShowOns;
  final OnSelectShowOn onSelectShowOn;

  @override
  State<ShowOnWidget> createState() => _ShowOnWidgetState();
}

class _ShowOnWidgetState extends State<ShowOnWidget> {
  /// show on
  final List<ShowOnEntity> _showOnList = CompanyFormMapper.showOnEntities;

  ///
  final TextEditingController _showOnController = TextEditingController();
  List<ShowOnEntity> _selectedShowOns = [];
  final GlobalKey _key = GlobalKey();
  final GlobalKey _wrapKey = GlobalKey();

  void _setSelectedShowOns(ShowOnEntity item) {
    if (item.selected == true) {
      setState(() {
        setState(() {
          _selectedShowOns.add(item);
        });
      });
      widget.onSelectShowOn(item, false);
    } else {
      _removeSelectedShowOns(item);
    }
  }

  void _removeSelectedShowOns(ShowOnEntity item) {
    setState(() {
      _selectedShowOns.removeWhere((it) => it.id == item.id);
    });
    widget.onSelectShowOn(item, true);
  }

  double checkWrapHeight(bool isAdding) {
    if (_wrapKey.currentContext == null) return 32.0;
    final RenderBox renderBox =
        _wrapKey.currentContext?.findRenderObject() as RenderBox;
    final double wrapHeight = renderBox.size.height;
    if (isAdding) {
      wrapHeight + 32.0;
    } else {
      wrapHeight - 32.0;
    }
    return wrapHeight;
  }

  @override
  void initState() {
    _selectedShowOns = List.from(widget.selectedShowOns);
    for (var item in _showOnList) {
      final selectedItem = _selectedShowOns.firstWhere(
            (selectedItem) => selectedItem.id == item.id,
        orElse: () => ShowOnEntity(id: item.id, name: item.name, selected: false),
      );

      item.selected = selectedItem.selected;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return _buildTagSelectionWidget(
      title: '',
      key: _key,
      wrapKey: _wrapKey,
      selectedTags: _selectedShowOns,
      textController: _showOnController,
      focusNode: FocusNode(),
      tagList: _showOnList,
      onTagRemoved: _removeSelectedShowOns,
      onSearchChanged: (v) async {},
      onTapDialog: () async {
        await showDialogShowOnDialog();
      },
      checkWrapHeight: checkWrapHeight,
    );
  }

  Widget _buildTagSelectionWidget({
    required String title,
    required GlobalKey key,
    required GlobalKey wrapKey,
    required List<ShowOnEntity> selectedTags,
    required TextEditingController textController,
    required FocusNode focusNode,
    required List<ShowOnEntity> tagList,
    required void Function(ShowOnEntity) onTagRemoved,
    required void Function(String) onSearchChanged,
    required Future<void> Function() onTapDialog,
    required double Function(bool) checkWrapHeight,
  }) {
    return Container(
      key: key,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xffE0E0E0)),
        borderRadius: const BorderRadius.all(Radius.circular(4)),
      ),
      margin: const EdgeInsets.symmetric(vertical: 12.0),
      child: InkWell(
        onTap: onTapDialog,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Wrap(
                key: wrapKey,
                spacing: 1.0,
                runSpacing: 1.0,
                children: [
                  if (selectedTags.isEmpty)
                    Container(
                      padding: const EdgeInsets.only(left: 8),
                      child: AppText.primary(
                        LocaleKeys.common_select_an_option.tr,
                        fontSize: 12,
                        color: AppColors.black333,
                      ),
                    ),
                  for (var tag in selectedTags.where((tag) => tag.selected))
                    Container(
                      margin: const EdgeInsets.only(
                          left: 3.0, top: 2.0, bottom: 1.0),
                      child: Chip(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4.0),
                        ),
                        backgroundColor: AppColors.green8DB,
                        onDeleted: () => onTagRemoved(tag),
                        deleteIcon: const Icon(
                          Icons.close,
                          color: AppColors.grey5F5,
                          size: 14.0,
                        ),
                        label: AppText.primary(
                          tag.name ?? '',
                          fontWeight: FontWeightType.regular,
                          color: AppColors.grey5F5,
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
                    height: tagList.any((tag) => tag.selected)
                        ? checkWrapHeight(true)
                        : 32.0,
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
    );
  }

  Future<void> showDialogShowOnDialog() async {
    RenderBox renderBox = _key.currentContext!.findRenderObject() as RenderBox;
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
                    child: ListView(
                      children: [
                        ..._showOnList.map<Widget>(
                          (v) => CheckBoxItem(
                            value: v,
                            onCheckboxItemChanged: _setSelectedShowOns,
                          ),
                        ),
                      ],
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
}

class CheckBoxItem extends StatefulWidget {
  const CheckBoxItem({
    super.key,
    required this.value,
    required this.onCheckboxItemChanged,
  });

  final Function(ShowOnEntity) onCheckboxItemChanged;
  final ShowOnEntity value;

  @override
  State<CheckBoxItem> createState() => _CheckBoxItemState();
}

class _CheckBoxItemState extends State<CheckBoxItem> {
  bool _selected = false;

  void _setSelected(bool? v, ShowOnEntity showOn) {
    setState(() {
      _selected = v!;
    });
    widget.onCheckboxItemChanged(showOn.copyWith(selected: _selected));
  }

  @override
  void initState() {
    _selected = widget.value.selected;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      child: InkWell(
        onTap: () async {
          await HapticFeedback.lightImpact();
          _setSelected(!_selected, widget.value);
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
                      value: _selected,
                      onChanged: (v) async {
                        await HapticFeedback.lightImpact();
                        _setSelected(v, widget.value);
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(widget.value.name ?? '')),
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
