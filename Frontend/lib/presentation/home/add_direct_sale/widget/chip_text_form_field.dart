import 'package:direct_sale/app/config/app_colors.dart';
import 'package:direct_sale/app/services/app_get_view_stateful.dart';
import 'package:direct_sale/generated/locales.g.dart';
import 'package:direct_sale/presentation/home/add_direct_sale/controllers/add_direct_sale_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../domain/entity/customer_tags_entity.dart';

class ChipTextFormField extends GetStatefulWidget<AddDirectSaleController> {
  const ChipTextFormField({super.key});

  @override
  State<ChipTextFormField> createState() => _ChipTextFormFieldState();
}

class _ChipTextFormFieldState extends State<ChipTextFormField> {
  final TextEditingController _controller = TextEditingController();
  GlobalKey tagsTypeKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        children: [
          Container(
            padding: const EdgeInsets.only(top: 5, bottom: 5),
            child: const Row(
              children: <Widget>[
                Text(
                  'Tags',
                  style: TextStyle(
                    color: Color(0xff333333),
                    fontWeight: FontWeight.w600,
                    fontSize: 14.0,
                  ),
                ),
              ],
            ),
          ),
          Container(
            key: tagsTypeKey,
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
                    spacing: 1.0,
                    runSpacing: 1.0,
                    children: [
                      for (int i = 0; i < widget.controller.customerTagsEntity.length; i++)
                        if (widget.controller.customerTagsEntity[i].isSelected == true)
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
                              onDeleted: () {
                                setState(() {
                                  // widget.controller.customerTagsEntity.removeAt(i);
                                });
                              },
                              label: Text(
                                widget.controller.customerTagsEntity[i].title ??
                                    '',
                                style: const TextStyle(
                                  color: Color(0xff333333),
                                ),
                              ),
                            ),
                          ),

                      TextFormField(
                        controller: _controller,
                        textAlign: TextAlign.start,
                        onFieldSubmitted: (value) {
                          if (_controller.text.isNotEmpty) {

                          }
                        },
                        autofocus: false,
                        onTap: () {
                          showTagsTypeDialog();
                        },
                        style: const TextStyle(
                            color: Color(0xff333333), fontSize: 12.0),
                        decoration: InputDecoration(
                          filled: false,
                          isDense: true,
                          hintText: LocaleKeys.common_select_an_option.tr,
                          contentPadding: const EdgeInsets.only(
                              left: 10, top: 13.0, bottom: 13.0),
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          hintStyle: const TextStyle(
                            color: AppColors.todoTitle,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 40.0,
                  height: 32.0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 1.0,
                        color: AppColors.greyFEF,
                      ),
                      Container(
                        alignment: Alignment.center,
                        child: const Icon(Icons.arrow_drop_down_outlined),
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

  void showTagsTypeDialog() {
    RenderBox renderBox = tagsTypeKey.currentContext!.findRenderObject() as RenderBox;
    Offset position = renderBox
        .localToGlobal(Offset.zero); // Get global position of the input field
    Size size = renderBox.size; // Get the size of the input field

    double screenWidth = Get.width;
    double dialogWidth =
        size.width + 80; // Use the TextField's width for the dialog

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
                      height: 200.0,
                      child: ListView(
                        children: [
                          ...widget.controller.customerTagsEntity
                              .map<Widget>((country) => _buildItemWidget(
                                    value: country,
                                    onCheckboxItemChanged: (item) {
                                      setState(() {
                                        item.isSelected = !item.isSelected;
                                      });
                                    },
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
                      hoverColor: AppColors.greyCCC,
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
