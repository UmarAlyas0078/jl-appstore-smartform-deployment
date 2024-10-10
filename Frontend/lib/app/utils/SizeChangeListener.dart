import 'package:flutter/material.dart';

class SizeChangeListener extends StatefulWidget {
  final Widget child;
  final Function(Size newSize) onSizeChange;

  const SizeChangeListener({
    Key? key,
    required this.child,
    required this.onSizeChange,
  }) : super(key: key);

  @override
  _SizeChangeListenerState createState() => _SizeChangeListenerState();
}

class _SizeChangeListenerState extends State<SizeChangeListener> {
  Size lastSize = Size.zero;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        Size newSize = Size(constraints.maxWidth, constraints.maxHeight);

        // Check if the size has changed significantly
        if (newSize.width != lastSize.width || newSize.height != lastSize.height) {
          widget.onSizeChange(newSize); // Call the provided function with the new size
          lastSize = newSize; // Update the last size to the new size
        }

        return widget.child; // Return the child widget
      },
    );
  }
}
