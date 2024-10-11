import 'package:flutter/material.dart';
import '../../app/config/app_colors.dart';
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
  // Using a single index to track the hovered item
  int? _hoveredIndex;

  @override
  Widget build(BuildContext context) {
    // Set maximum height if there are more than 10 items
    double maxHeight = widget.items.length > 8
        ? 300.0
        : widget.items.length * 50.0; // Adjust item height based on item count

    return LayoutBuilder(
      builder: (context, constraints) {
        // Calculate the width based on the longest item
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
                offset: const Offset(0, 4), // Shadow position
              ),
            ],
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight:
                  maxHeight, // Constrain height to maxHeight based on items count
            ),
            child: SingleChildScrollView(
              physics: widget.items.length > 10
                  ? const BouncingScrollPhysics() // Enable scrolling if there are more than 10 items
                  : const NeverScrollableScrollPhysics(),
              // Disable scrolling for fewer than 10 items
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
                        widget.onItemSelect(currentItem);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: _hoveredIndex == index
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
          ),
        );
      },
    );
  }

  double _getItemWidth(DropDownItem item) {
    // Calculate the width of the item widget based on its text
    final TextPainter textPainter = TextPainter(
      text: TextSpan(
        text: item.title, // Use the title or any other text property
        style: const TextStyle(fontSize: 16), // Use appropriate style
      ),
      maxLines: 1,
      textDirection: TextDirection.ltr,
    )..layout();
    return textPainter.size.width + 16; // Adding padding to the width
  }

  void _updateHoveredIndex(int? index) {
    // Update hovered index with a debounce mechanism if necessary
    setState(() {
      _hoveredIndex = index;
    });
  }
}
