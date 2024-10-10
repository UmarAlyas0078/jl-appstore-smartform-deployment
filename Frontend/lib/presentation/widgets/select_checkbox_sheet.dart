import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../app/config/app_colors.dart';
import 'app_text.dart';

// Future<void> showSelectCheckBoxSheet({
//   required String title,
//   required List<(String, dynamic)> data,
//   required List<(String, dynamic)> selectedData,
//   required Function(bool) onDialogAreShowing,
//   required Function(List<(String, dynamic)>) onCheckboxItemSelected,
// }) async {
//   return await showModalBottomSheet(
//     context: Get.context!,
//     builder: (BuildContext context) {
//       return SelectCheckboxSheet(
//         data: data,
//         selectedData: selectedData,
//         title: title,
//         onCheckboxItemSelected: onCheckboxItemSelected,
//         onDialogAreShowing: onDialogAreShowing,
//       );
//     },
//     isScrollControlled: true,
//     backgroundColor: AppColors.white,
//     shape: RoundedRectangleBorder(
//       borderRadius: BorderRadius.only(
//         topLeft: Radius.circular(8.5),
//         topRight: Radius.circular(8.5),
//       ),
//     ),
//   );
// }

typedef OnSelectCheckboxItemSelected = Function(List<(String, dynamic)> value);

typedef OnSelectCheckboxItemChanged = Function((String, dynamic));

class SelectCheckboxSheet extends StatefulWidget {
  const SelectCheckboxSheet({
    required this.title,
    required this.data,
    required this.selectedData,
    required this.onCheckboxItemSelected,
    required this.onDialogAreShowing,
    super.key,
  });

  // Title
  final String title;

  // Data
  final List<(String, dynamic)> data;

  // Selected Data
  final List<(String, dynamic)> selectedData;

  /// Detect bottom sheet are showing
  final Function(bool) onDialogAreShowing;

  // On done action
  final OnSelectCheckboxItemSelected onCheckboxItemSelected;

  @override
  State<SelectCheckboxSheet> createState() => _SelectCheckboxBottomState();
}

class _SelectCheckboxBottomState extends State<SelectCheckboxSheet> {
  /// TextEditingController
  final _textEditingController = TextEditingController();

  /// Data
  List<(String, dynamic)> _data = [];

  GlobalKey tagsTypeKey = GlobalKey();

  /// Self view height
  double get _selfHeight => MediaQuery.sizeOf(context).height * .91;

  /// Selected index
  List<(String, dynamic)> _selectedItems = [];

  /// Not available
  String get _notAvailableText =>
      'No ${widget.title.split(' ').last.toLowerCase()} available to display.';

  /// On item change
  void _onCheckboxItemChanged((String, dynamic) item) {
    final isContained = _selectedItems.indexWhere((it) => it == item);
    setState(() {
      if (isContained != -1) {
        _selectedItems.removeWhere((it) => it == item);
      } else {
        _selectedItems.add(item);
      }
    });
  }

  // On search
  void _onSearchItem(String value) {
    setState(() {
      _data = List<(String, dynamic)>.from(widget.data
          .where((it) => '${it.$2}'.toLowerCase().contains(value.toLowerCase()))
          .toList());
    });
  }

  @override
  void initState() {
    widget.onDialogAreShowing(true);
    this._data = List<(String, dynamic)>.from(widget.data);
    this._selectedItems = List<(String, dynamic)>.from(widget.selectedData);
    super.initState();
  }

  @override
  void dispose() {
    widget.onDialogAreShowing(false);
    SystemChannels.textInput.invokeMethod('TextInput.hide');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
         key:tagsTypeKey,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.black0E0),
            color: AppColors.white,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _buildSelectedOptions(),
            ],
          ),
        ), // Empty Widget
      ],
    );
  }

  /// Build item widget
  Widget _buildItemWidget({
    required (String, dynamic) value,
    required OnSelectCheckboxItemChanged onCheckboxItemChanged,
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
              padding: EdgeInsets.symmetric(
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
                      hoverColor: AppColors.greyCCC,
                      activeColor: AppColors.green9A5,
                      side: MaterialStateBorderSide.resolveWith(
                        (states) => BorderSide(
                          width: 1.0,
                          color: AppColors.greyCCC,
                        ),
                      ),
                      value: _selectedItems.contains(value),
                      onChanged: (_) async {
                        await HapticFeedback.lightImpact();
                        onCheckboxItemChanged(value);
                      },
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(child: Text('${value.$2}')),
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

  /// Build selected option
  Widget _buildSelectedOptions() {
    // if (_selectedItems.isEmpty) return SizedBox.shrink();
    return Container(
      alignment: Alignment.topLeft,
      // margin: EdgeInsets.symmetric(horizontal: 16),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        alignment: WrapAlignment.start,
        children: [
          ..._selectedItems.map((e) {
            return Container(
              height: 28,
              decoration: const BoxDecoration(
                color: Color(0xffE7F7FD),
                borderRadius: BorderRadius.all(Radius.circular(4)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  ConstrainedBox(
                    constraints: BoxConstraints(
                        minHeight: 28,
                        maxHeight: 28,
                        maxWidth: MediaQuery.sizeOf(context).width * .8),
                    child: Padding(
                      padding:
                      const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
                      child: AppText.primary(
                        e.$2,
                        maxLines: 1,
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.only(top: 1),
                    width: 31,
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          _selectedItems.removeAt(_selectedItems.indexOf(e));
                        });
                      },
                      child: Icon(
                        Icons.close_rounded,
                        color: AppColors.todoTitle,
                        size: 17,
                      ),
                    ),
                  )
                ],
              ),
            );
          }).toList(),
          // Add TextFormField after chips
          Container(
            color: AppColors.red,
            width: 150,
            height: 32.0,
            child: TextField(
              controller: _textEditingController,
              style: const TextStyle(color: Color(0xff333333), fontSize: 14),
              textCapitalization: TextCapitalization.sentences,
              textAlignVertical: TextAlignVertical.top,
              scrollPadding: EdgeInsets.zero,
              onChanged: _onSearchItem,
              onTap: () => showTagsTypeDialog(),
              decoration: InputDecoration(
                hintText: 'Search'.tr,
                border: InputBorder.none,
              ),
            ),
          ),
        ]
      ),
    );
  }

  void showTagsTypeDialog() {
    RenderBox renderBox = tagsTypeKey.currentContext!.findRenderObject() as RenderBox;
    Offset position = renderBox.localToGlobal(Offset.zero); // Get global position of the input field
    Size size = renderBox.size; // Get the size of the input field

    double screenWidth = Get.width;
    double dialogWidth = size.width + 80; // Use the TextField's width for the dialog

    double leftPosition = position.dx - (dialogWidth - size.width) / 2.0;

    // Prevent the dialog from going outside the screen width
    if (leftPosition + dialogWidth > screenWidth) {
      leftPosition = screenWidth - dialogWidth; // Adjust to fit within the screen bounds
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
                    height: 200.0,
                    // padding: const EdgeInsets.all(4.0),
                    child: ListView(
                      children: [
                        ..._data.map<Widget>((country) => _buildItemWidget(
                          value: country,
                          onCheckboxItemChanged: _onCheckboxItemChanged,
                        )),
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
}
