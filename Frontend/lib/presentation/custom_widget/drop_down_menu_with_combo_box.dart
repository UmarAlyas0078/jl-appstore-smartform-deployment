import 'package:flutter/material.dart';
import '../../app/config/app_colors.dart';
import '../model/drop_down_item.dart';

class DropDownMenuWithCheckboxWidget extends StatefulWidget {
  const DropDownMenuWithCheckboxWidget({
    super.key,
    this.width,
    required this.onItemSelect,
    required this.items,
    required this.itemBuilder,
  });

  final double? width;
  final Function(DropDownItem, bool) onItemSelect; // Callback to include state (selected/unselected)
  final List<DropDownItem> items; // List of items
  final Widget Function(DropDownItem) itemBuilder; // Function to build item UI

  @override
  _DropDownMenuWithCheckboxWidgetState createState() =>
      _DropDownMenuWithCheckboxWidgetState();
}

class _DropDownMenuWithCheckboxWidgetState
    extends State<DropDownMenuWithCheckboxWidget> {
  // To track the index of the currently hovered item
  int? _hoveredIndex;

  // Track checked state for each item
  List<bool>? _selectedCheckboxValues;

  @override
  void initState() {
    super.initState();
    // Initialize checkbox values based on the number of items
    _selectedCheckboxValues = List.filled(widget.items.length, false);
  }

  @override
  Widget build(BuildContext context) {
    double maxHeight =
    widget.items.length > 8 ? 300.0 : widget.items.length * 50.0;

    return LayoutBuilder(
      builder: (context, constraints) {
        double dropdownWidth = widget.width ?? 200;
        if (widget.items.isNotEmpty) {
          final double maxItemWidth = widget.items
              .map((item) => _getItemWidth(item))
              .reduce((a, b) => a > b ? a : b);
          dropdownWidth =
          maxItemWidth > dropdownWidth ? maxItemWidth : dropdownWidth;
        }

        return Container(
          width: dropdownWidth,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(4),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                spreadRadius: 0,
                blurRadius: 4,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: maxHeight,
            ),
            child: SingleChildScrollView(
              physics: widget.items.length > 10
                  ? const BouncingScrollPhysics()
                  : const NeverScrollableScrollPhysics(),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(widget.items.length, (index) {
                  final DropDownItem currentItem = widget.items[index];
                  return MouseRegion(
                    onEnter: (_) => _updateHoveredIndex(index),
                    onExit: (_) => _updateHoveredIndex(null),
                    child: InkWell(
                      onTap: () {
                        // Handle item selection
                        setState(() {
                          _selectedCheckboxValues![index] =
                          !_selectedCheckboxValues![index]; // Toggle state
                        });
                        // Notify the parent about the selection
                        widget.onItemSelect(currentItem, _selectedCheckboxValues![index]);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: _hoveredIndex == index
                              ? AppColors.grey96
                              : Colors.transparent,
                        ),
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        child: Row(
                          children: [
                            Checkbox(
                              activeColor: AppColors.cyanShade30,
                              value: _selectedCheckboxValues![index],
                              onChanged: (bool? value) {
                                // Update checkbox state and notify parent
                                setState(() {
                                  _selectedCheckboxValues![index] = value!;
                                });
                                // Notify the parent about the selection
                                widget.onItemSelect(currentItem, value!);
                              },
                            ),
                            const SizedBox(width: 6),
                            // The text part of each dropdown item
                            widget.itemBuilder(currentItem),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        );
      },
    );
  }

  double _getItemWidth(DropDownItem item) {
    final TextPainter textPainter = TextPainter(
      text: TextSpan(
        text: item.title, // Use the title or any other text property
        style: const TextStyle(fontSize: 14),
      ),
      maxLines: 1,
      textDirection: TextDirection.ltr,
    )..layout();
    return textPainter.size.width + 14; // Adding padding to the width
  }

  void _updateHoveredIndex(int? index) {
    setState(() {
      _hoveredIndex = index;
    });
  }
}