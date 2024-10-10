import 'package:flutter/material.dart';

import '../../../../app/config/app_colors.dart';

class CustomAppSwitch extends StatefulWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final Color activeColor;
  final Color inactiveColor;
  final double outerWidth;
  final double outerHeight;
  final double innerWidth;
  final double innerHeight;
  final double leftOffset;
  final double offset;
  final double switchRadius;

  const CustomAppSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.activeColor = AppColors.green9A5,
    this.inactiveColor = AppColors.greyCCC,
    this.outerWidth = 60,
    this.outerHeight = 30,
    this.innerWidth = 30,
    this.innerHeight = 30,
    this.leftOffset = 30,
    this.offset = 0,
    this.switchRadius = 15,
  });

  @override
  State<CustomAppSwitch> createState() => _CustomAppSwitchState();
}

class _CustomAppSwitchState extends State<CustomAppSwitch> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        widget.onChanged(!widget.value);
      },
      child: Container(
        width: widget.outerWidth,
        height: widget.outerHeight,
        decoration: BoxDecoration(
          color: widget.value ? widget.activeColor : widget.inactiveColor,
          borderRadius: BorderRadius.circular(widget.switchRadius),
        ),
        child: Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              left: widget.value ? widget.leftOffset : widget.offset,
              top: widget.offset,
              bottom: widget.offset,
              child: Container(
                width: widget.innerWidth,
                height: widget.innerHeight,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(widget.switchRadius),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}