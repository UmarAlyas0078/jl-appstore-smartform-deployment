import 'package:smart_form_deployment/app/config/app_colors.dart';
import 'package:smart_form_deployment/app/config/app_icon.dart';
import 'package:smart_form_deployment/presentation/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DrawTextView extends StatefulWidget {
  final String text;
  final AppIconBuilder icon;
  final VoidCallback onTap;
  final double iconWidth;
  final double iconHeight;
  final bool selected;
  final FontWeightType fontWeightType;
  final List<Widget>? expandedItemList; // Nullable list

  const DrawTextView({
    super.key,
    required this.text,
    required this.icon,
    required this.onTap,
    this.iconWidth = 24,
    this.iconHeight = 24,
    this.selected = false,
    this.fontWeightType = FontWeightType.regular,
    this.expandedItemList,
  });

  @override
  _DrawTextViewState createState() {
    return _DrawTextViewState();
  }
}

class _DrawTextViewState extends State<DrawTextView> {
  bool _isPressed = false;
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7.0, vertical: 0.0),
      child: Material(
        color: widget.selected ? AppColors.greyFEF : Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4), // Adjust radius as needed
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            MouseRegion(
              onEnter: (_) {
                setState(() {
                  _isHovered = true;
                });
              },
              onExit: (_) {
                setState(() {
                  _isHovered = false;
                });
              },
              child: InkWell(
                highlightColor: Colors.transparent,
                // Optional
                onTap: widget.onTap,
                borderRadius: BorderRadius.circular(8),
                onTapDown: (_) {
                  setState(() {
                    _isPressed = true;
                  });
                },
                onTapUp: (_) {
                  setState(() {
                    _isPressed = false;
                  });
                },
                onTapCancel: () {
                  setState(() {
                    _isPressed = false;
                  });
                },
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: <Widget>[
                      widget.icon.widget(
                        width: widget.iconWidth,
                        height: widget.iconHeight,
                      ),
                      const SizedBox(width: 10), // Right margin
                      AppText.regular(
                        widget.text.tr,
                        fontWeight: (widget.fontWeightType ==
                                    FontWeightType.semiBold) ||
                                _isPressed ||
                                _isHovered ||
                                widget.selected
                            ? FontWeightType.semiBold
                            : FontWeightType.regular,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (widget.expandedItemList != null)
              Padding(
                padding: const EdgeInsets.symmetric(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: widget.expandedItemList!,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
