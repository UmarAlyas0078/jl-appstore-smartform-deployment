import 'package:direct_sale/app/config/app_colors.dart';
import 'package:direct_sale/generated/locales.g.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../model/drop_down_item.dart';

class DropDownMenuWidget extends StatefulWidget {
  const DropDownMenuWidget({
    super.key,
    this.width,
    required this.onItemSelect,
    required this.items,
    required this.itemBuilder,
  });

  final double? width;
  final Function(DropDownItem) onItemSelect;
  final List<DropDownItem> items;
  final Widget Function(DropDownItem) itemBuilder;

  @override
  _DropDownMenuWidgetState createState() => _DropDownMenuWidgetState();
}

class _DropDownMenuWidgetState extends State<DropDownMenuWidget> {
  final List<bool> _hoveredItems = [];

  @override
  void initState() {
    super.initState();
    _hoveredItems.addAll(List.generate(widget.items.length, (_) => false));
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          width: widget.width ?? 200,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(4),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                spreadRadius: 0,
                blurRadius: 4,
                offset: const Offset(0, 4), // Shadow position
              ),
            ],
          ),
          child: _dropdownItem(),
        );
      },
    );
  }

  Widget _dropdownItem() {
    const double maxHeight = 300.0; // Max height for dropdown
    if (widget.items.isEmpty) {
      return _emptyItem();
    } else {
      return ConstrainedBox(
        constraints: const BoxConstraints(
          maxHeight: maxHeight,
        ),
        child: SingleChildScrollView(
          physics: widget.items.length > 5
              ? const BouncingScrollPhysics() // Enable scrolling if too many items
              : const NeverScrollableScrollPhysics(),
          // Disable scrolling if few items
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(widget.items.length, (index) {
              final DropDownItem currentItem = widget.items[index];
              return MouseRegion(
                onEnter: (_) {
                  setState(() {
                    _hoveredItems[index] = true;
                  });
                },
                onExit: (_) {
                  setState(() {
                    _hoveredItems[index] = false;
                  });
                },
                child: InkWell(
                  onTap: () {
                    widget.onItemSelect(currentItem);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: _hoveredItems[index]
                          ? AppColors.grey96
                          : Colors.transparent,
                    ),
                    width: double.infinity,
                    child: widget.itemBuilder(currentItem),
                  ),
                ),
              );
            }),
          ),
        ),
      );
    }
  }

  Widget _emptyItem() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(LocaleKeys.txtEmptyData_txt_empty_data.tr),
      ),
    );
  }
}
