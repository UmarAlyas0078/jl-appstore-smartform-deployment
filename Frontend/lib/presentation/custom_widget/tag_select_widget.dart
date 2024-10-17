import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_form_deployment/presentation/model/drop_down_item.dart';

import '../../app/config/app_colors.dart';
import 'app_text_builder.dart';
import 'overlay_manager.dart';

class TagSelectorWidget extends StatefulWidget {
  const TagSelectorWidget({super.key});

  @override
  _TagSelectorWidgetState createState() => _TagSelectorWidgetState();
}

class _TagSelectorWidgetState extends State<TagSelectorWidget>
    with SingleTickerProviderStateMixin {
  final RxList<String> selectedTags = <String>[].obs;
  final TextEditingController searchController = TextEditingController();
  RxBool isDropdownOpen = false.obs;

  final GlobalKey globalKey = GlobalKey();

  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _animation = Tween<double>(begin: 0.0, end: 0.5).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    isDropdownOpen.listen((isOpen) {
      if (isOpen) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  void toggleDropdown() {
    _handleDropdownTap(globalKey, context, isDropdownOpen);
  }

  void _handleDropdownTap(
      GlobalKey dropdownKey, BuildContext context, RxBool dropdownIcon) {
    setState(() {
      dropdownIcon.value = !dropdownIcon.value;
    });
    if (dropdownIcon.value) {
      OverlayManager().overlayDropDownWidget.showOverlay(
            context: context,
            buttonKey: dropdownKey,
            items: mockItems(),
            onItemSelect: (selectedItem) {
              setState(() {
                selectedTags.add(selectedItem.title);
              });
              isDropdownOpen.value = false;
            },
          );
    } else {
      OverlayManager().overlayDropDownWidget.removeOverlay();
    }
  }

  void selectTag(String tag) {
    if (selectedTags.contains(tag)) {
      selectedTags.remove(tag);
    } else {
      selectedTags.add(tag);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      key: globalKey,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.grey90, width: 1.5),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(() {
            return Visibility(
              visible: selectedTags.isNotEmpty,
              child: Padding(
                padding: const EdgeInsets.all(3.0),
                child: IntrinsicHeight(
                  child: Wrap(
                    spacing: 4.0,
                    runSpacing: 2.0,
                    children: selectedTags.map((tag) {
                      return Chip(
                        label: Text(
                          tag,
                          style: const TextStyle(color: Colors.white),
                        ),
                        backgroundColor: AppColors.oceanShade11,
                        shape: RoundedRectangleBorder(
                          side: const BorderSide(
                            color: AppColors.oceanShade11,
                            width: 0.5,
                          ),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        deleteIcon:
                            const Icon(Icons.clear, color: Colors.white),
                        onDeleted: () => selectTag(tag),
                      );
                    }).toList(),
                  ),
                ),
              ),
            );
          }),
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: TextField(
                    style: AppTextBuilder.buildTextStyle(AppColors.black),
                    cursorColor: Colors.black,
                    controller: searchController,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Select options',
                      // Adjust vertical padding
                      suffixIcon: AnimatedBuilder(
                        animation: _animation,
                        builder: (context, child) {
                          return Transform.rotate(
                            angle: _animation.value * 2 * 3.14159,
                            child: IconButton(
                              icon: const Icon(Icons.arrow_drop_down),
                              onPressed: () {
                                _handleDropdownTap(
                                    globalKey, context, isDropdownOpen);
                              },
                            ),
                          );
                        },
                      ),
                    ),
                    onTap: () {
                      _handleDropdownTap(globalKey, context, isDropdownOpen);
                    },
                    onChanged: (value) {
                      setState(() {});
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
